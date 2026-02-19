import { useState, useRef, useEffect } from 'react'
import { Settings, Upload, Trash2, Image, Save, RefreshCw } from 'lucide-react'
import { getSettings, updateSettings } from '../services/api'

function SettingsPage() {
    const [backgroundImage, setBackgroundImage] = useState(null)
    const [previewUrl, setPreviewUrl] = useState(null)
    const [isLoading, setIsLoading] = useState(false)
    const [isSaving, setIsSaving] = useState(false)
    const [message, setMessage] = useState({ type: '', text: '' })
    const fileInputRef = useRef(null)

    // Load saved image on mount
    useEffect(() => {
        const loadSettings = async () => {
            try {
                const data = await getSettings()
                const settings = data?.settings || {}
                const loginBg = settings.login_bg_image || settings.loginBackgroundImage || null
                if (loginBg) {
                    // Store the raw value for saving
                    setBackgroundImage(loginBg)
                    // For preview, construct full backend URL if it's just a filename
                    if (loginBg.startsWith('http') || loginBg.startsWith('data:')) {
                        setPreviewUrl(loginBg)
                    } else {
                        setPreviewUrl(`https://iptv-webos-bk.kltoq7.easypanel.host/uploads/${loginBg}`)
                    }
                }
            } catch (error) {
                console.error('Error loading settings:', error)
            }
        }
        loadSettings()
    }, [])

    const handleFileSelect = (e) => {
        const file = e.target.files[0]
        if (!file) return

        // Validate file type
        if (!file.type.startsWith('image/')) {
            setMessage({ type: 'error', text: 'Por favor, selecione apenas arquivos de imagem.' })
            return
        }

        // Validate file size (max 5MB)
        if (file.size > 5 * 1024 * 1024) {
            setMessage({ type: 'error', text: 'A imagem deve ter no máximo 5MB.' })
            return
        }

        setIsLoading(true)
        const reader = new FileReader()
        reader.onload = (event) => {
            const base64 = event.target.result
            setBackgroundImage(base64)
            setPreviewUrl(base64)
            setIsLoading(false)
            setMessage({ type: 'info', text: 'Imagem carregada. Clique em "Salvar" para aplicar.' })
        }
        reader.onerror = () => {
            setIsLoading(false)
            setMessage({ type: 'error', text: 'Erro ao carregar a imagem.' })
        }
        reader.readAsDataURL(file)
    }

    const handleSave = async () => {
        setIsSaving(true)
        try {
            const data = await updateSettings({ loginBackgroundImage: backgroundImage })
            if (data.success) {
                setMessage({ type: 'success', text: 'Imagem de fundo salva com sucesso!' })
            } else {
                setMessage({ type: 'error', text: 'Erro ao salvar a imagem.' })
            }
        } catch (error) {
            console.error('Error saving settings:', error)
            setMessage({ type: 'error', text: 'Erro ao conectar com o servidor.' })
        }
        setIsSaving(false)
    }

    const handleRemove = async () => {
        setBackgroundImage(null)
        setPreviewUrl(null)
        if (fileInputRef.current) {
            fileInputRef.current.value = ''
        }

        try {
            await updateSettings({ loginBackgroundImage: null })
            setMessage({ type: 'success', text: 'Imagem removida com sucesso!' })
        } catch (error) {
            console.error('Error removing image:', error)
        }
    }

    const handleReset = () => {
        handleRemove()
        setMessage({ type: 'info', text: 'Configurações restauradas para o padrão.' })
    }

    return (
        <div className="settings-page">
            <div className="page-header">
                <div className="page-header__title">
                    <Settings size={28} />
                    <h1>Configurações</h1>
                </div>
                <p className="page-header__subtitle">
                    Personalize a aparência do sistema
                </p>
            </div>

            {/* Login Background Section */}
            <div className="settings-section">
                <div className="settings-section__header">
                    <Image size={20} />
                    <h2>Imagem de Fundo do Login</h2>
                </div>
                <p className="settings-section__description">
                    Configure uma imagem de fundo personalizada para a tela de login dos usuários.
                    A imagem será exibida em 100% da largura e altura da tela.
                </p>

                {/* Message Alert */}
                {message.text && (
                    <div className={`alert alert--${message.type}`}>
                        {message.text}
                    </div>
                )}

                {/* Image Preview */}
                <div className="image-preview-container">
                    {previewUrl ? (
                        <div className="image-preview">
                            <img src={previewUrl} alt="Preview do fundo" />
                            <div className="image-preview__overlay">
                                <button
                                    className="btn btn-danger btn-sm"
                                    onClick={handleRemove}
                                >
                                    <Trash2 size={16} />
                                    Remover
                                </button>
                            </div>
                        </div>
                    ) : (
                        <div className="image-placeholder">
                            <Image size={48} />
                            <p>Nenhuma imagem selecionada</p>
                            <span>A tela de login usará o gradiente padrão</span>
                        </div>
                    )}
                </div>

                {/* Upload Controls */}
                <div className="settings-controls">
                    <input
                        ref={fileInputRef}
                        type="file"
                        accept="image/*"
                        onChange={handleFileSelect}
                        style={{ display: 'none' }}
                        id="background-upload"
                    />
                    <label htmlFor="background-upload" className="btn btn-secondary">
                        <Upload size={18} />
                        {isLoading ? 'Carregando...' : 'Selecionar Imagem'}
                    </label>

                    <button
                        className="btn btn-primary"
                        onClick={handleSave}
                        disabled={isLoading || isSaving}
                    >
                        <Save size={18} />
                        {isSaving ? 'Salvando...' : 'Salvar'}
                    </button>

                    <button
                        className="btn btn-outline"
                        onClick={handleReset}
                    >
                        <RefreshCw size={18} />
                        Restaurar Padrão
                    </button>
                </div>

                {/* Tips */}
                <div className="settings-tips">
                    <h4>Dicas:</h4>
                    <ul>
                        <li>Use imagens com resolução de pelo menos 1920x1080 pixels</li>
                        <li>Formatos suportados: JPG, PNG, WebP</li>
                        <li>Tamanho máximo: 5MB</li>
                        <li>Imagens escuras funcionam melhor com o painel de login</li>
                    </ul>
                </div>
            </div>
        </div>
    )
}

export default SettingsPage
