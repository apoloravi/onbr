/**
 * Error Boundary Component
 * Catches React errors and displays fallback UI
 */

import React from 'react';

class ErrorBoundary extends React.Component {
    constructor(props) {
        super(props);
        this.state = {
            hasError: false,
            error: null,
            errorInfo: null
        };
    }

    static getDerivedStateFromError(error) {
        // Update state so the next render will show the fallback UI
        return { hasError: true };
    }

    componentDidCatch(error, errorInfo) {
        // Log error to console (can also send to logging service)
        console.error('Error Boundary caught an error:', error, errorInfo);

        this.setState({
            error,
            errorInfo
        });

        // TODO: Send error to logging service
        // logErrorToService(error, errorInfo);
    }

    handleReset = () => {
        this.setState({
            hasError: false,
            error: null,
            errorInfo: null
        });
    };

    render() {
        if (this.state.hasError) {
            // Fallback UI
            return (
                <div style={styles.container}>
                    <div style={styles.card}>
                        <div style={styles.icon}>⚠️</div>
                        <h1 style={styles.title}>Algo deu errado</h1>
                        <p style={styles.message}>
                            Desculpe, ocorreu um erro inesperado. Tente recarregar a página.
                        </p>

                        {process.env.NODE_ENV === 'development' && this.state.error && (
                            <details style={styles.details}>
                                <summary style={styles.summary}>Detalhes do erro (modo desenvolvimento)</summary>
                                <pre style={styles.errorStack}>
                                    <strong>Error:</strong> {this.state.error.toString()}
                                    {'\n\n'}
                                    <strong>Stack:</strong>
                                    {'\n'}
                                    {this.state.errorInfo?.componentStack}
                                </pre>
                            </details>
                        )}

                        <div style={styles.actions}>
                            <button onClick={this.handleReset} style={styles.buttonSecondary}>
                                Tentar novamente
                            </button>
                            <button onClick={() => window.location.reload()} style={styles.buttonPrimary}>
                                Recarregar página
                            </button>
                        </div>
                    </div>
                </div>
            );
        }

        return this.props.children;
    }
}

const styles = {
    container: {
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        minHeight: '100vh',
        backgroundColor: '#f5f5f5',
        padding: '20px'
    },
    card: {
        backgroundColor: 'white',
        borderRadius: '8px',
        padding: '40px',
        maxWidth: '600px',
        width: '100%',
        boxShadow: '0 2px 10px rgba(0,0,0,0.1)',
        textAlign: 'center'
    },
    icon: {
        fontSize: '64px',
        marginBottom: '20px'
    },
    title: {
        fontSize: '24px',
        fontWeight: '600',
        color: '#333',
        marginBottom: '12px'
    },
    message: {
        fontSize: '16px',
        color: '#666',
        marginBottom: '24px',
        lineHeight: '1.5'
    },
    details: {
        textAlign: 'left',
        marginTop: '24px',
        padding: '16px',
        backgroundColor: '#f9f9f9',
        borderRadius: '4px',
        border: '1px solid #e0e0e0'
    },
    summary: {
        cursor: 'pointer',
        fontWeight: '600',
        marginBottom: '12px',
        color: '#666'
    },
    errorStack: {
        fontSize: '12px',
        color: '#c00',
        overflow: 'auto',
        maxHeight: '200px',
        whiteSpace: 'pre-wrap',
        wordBreak: 'break-word'
    },
    actions: {
        display: 'flex',
        gap: '12px',
        justifyContent: 'center',
        marginTop: '24px'
    },
    buttonPrimary: {
        backgroundColor: '#4CAF50',
        color: 'white',
        border: 'none',
        padding: '12px 24px',
        borderRadius: '4px',
        fontSize: '14px',
        fontWeight: '600',
        cursor: 'pointer',
        transition: 'background-color 0.2s'
    },
    buttonSecondary: {
        backgroundColor: '#fff',
        color: '#666',
        border: '1px solid #ddd',
        padding: '12px 24px',
        borderRadius: '4px',
        fontSize: '14px',
        fontWeight: '600',
        cursor: 'pointer',
        transition: 'background-color 0.2s'
    }
};

export default ErrorBoundary;
