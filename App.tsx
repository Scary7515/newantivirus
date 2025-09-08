import React, { useState, useCallback, useEffect } from 'react';
import { AppStatus, Threat, ScanHistoryEntry, Feature } from './types';
import Dashboard from './components/Dashboard';
import ScanView from './components/ScanView';
import ResultsView from './components/ResultsView';
import OptimizationView from './components/OptimizationView';
import FeatureView from './components/FeatureView';
import WebProtectionView from './components/WebProtectionView';
import PrivacyProtectionView from './components/PrivacyProtectionView';

const App: React.FC = () => {
    const [status, setStatus] = useState<AppStatus>(AppStatus.IDLE);
    const [threats, setThreats] = useState<Threat[]>([]);
    const [scanHistory, setScanHistory] = useState<ScanHistoryEntry[]>([]);
    const [viewingFeature, setViewingFeature] = useState<Feature | null>(null);

    useEffect(() => {
        try {
            const storedHistory = localStorage.getItem('scanHistory');
            if (storedHistory) {
                setScanHistory(JSON.parse(storedHistory));
            }
        } catch (error) {
            console.error("Failed to load scan history from localStorage", error);
        }
    }, []);

    const handleScanComplete = useCallback((foundThreats: Threat[]) => {
        const newEntry: ScanHistoryEntry = {
            id: `scan-${Date.now()}`,
            timestamp: Date.now(),
            threatsFound: foundThreats.length,
        };

        setScanHistory(prevHistory => {
            const updatedHistory = [newEntry, ...prevHistory].slice(0, 20); // Keep last 20 scans
            try {
                localStorage.setItem('scanHistory', JSON.stringify(updatedHistory));
            } catch (error) {
                console.error("Failed to save scan history to localStorage", error);
            }
            return updatedHistory;
        });

        setThreats(foundThreats);
        setStatus(AppStatus.RESULTS);
    }, []);

    const handleStartScan = useCallback(() => {
        setThreats([]);
        setStatus(AppStatus.SCANNING);
    }, []);

    const handleReturnToDashboard = useCallback(() => {
        setStatus(AppStatus.IDLE);
        setThreats([]);
        setViewingFeature(null);
    }, []);
    
    const handleCleanThreats = useCallback(() => {
        // In a real app, this would perform cleaning actions.
        // Here, we just return to a clean dashboard.
        setStatus(AppStatus.IDLE);
        setThreats([]);
    }, []);

    const handleFeatureClick = useCallback((feature: Feature) => {
        if (feature.title === 'System Optimizer') {
            setStatus(AppStatus.OPTIMIZING);
        } else if (feature.title === 'Web Protection') {
            setViewingFeature(feature);
            setStatus(AppStatus.VIEWING_FEATURE);
        } else if (feature.title === 'Privacy Protection') {
            setViewingFeature(feature);
            setStatus(AppStatus.VIEWING_FEATURE);
        } else {
            setViewingFeature(feature);
            setStatus(AppStatus.VIEWING_FEATURE);
        }
    }, []);

    const renderContent = () => {
        switch (status) {
            case AppStatus.SCANNING:
                return <ScanView onScanComplete={handleScanComplete} />;
            case AppStatus.RESULTS:
                return <ResultsView threats={threats} onClean={handleCleanThreats} onReturn={handleReturnToDashboard} />;
            case AppStatus.OPTIMIZING:
                return <OptimizationView onComplete={handleReturnToDashboard} />;
            case AppStatus.VIEWING_FEATURE:
                if (!viewingFeature) {
                    // This is a fallback in case state is inconsistent
                    handleReturnToDashboard();
                    return null;
                }
                // Route to specific feature views
                if (viewingFeature.title === 'Web Protection') {
                    return <WebProtectionView onReturn={handleReturnToDashboard} />;
                } else if (viewingFeature.title === 'Privacy Protection') {
                    return <PrivacyProtectionView onReturn={handleReturnToDashboard} />;
                } else {
                    return <FeatureView feature={viewingFeature} onReturn={handleReturnToDashboard} />;
                }
            case AppStatus.IDLE:
            default:
                return <Dashboard onStartScan={handleStartScan} scanHistory={scanHistory} onFeatureClick={handleFeatureClick} />;
        }
    };

    return (
        <div className="min-h-screen bg-slate-900 text-white font-sans flex items-center justify-center p-4">
            <div className="w-full max-w-md mx-auto bg-slate-800 rounded-3xl shadow-2xl shadow-cyan-500/10 overflow-hidden">
                <div className="p-6 md:p-8">
                    {renderContent()}
                </div>
                <div className="px-6 pb-4 border-t border-slate-700/50">
                    <div className="text-center">
                        <a 
                            href="https://zpluscybertech.com" 
                            target="_blank" 
                            rel="noopener noreferrer"
                            className="text-xs text-slate-500 hover:text-cyan-400 transition-colors duration-200"
                        >
                            Powered by ZPlus CyberTech
                        </a>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default App;
