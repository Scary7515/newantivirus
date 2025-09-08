export enum AppStatus {
  IDLE,
  SCANNING,
  RESULTS,
  OPTIMIZING,
  VIEWING_FEATURE,
}

export enum ThreatLevel {
  LOW,
  MEDIUM,
  HIGH,
}

export interface Threat {
  id: string;
  name: string;
  type: string;
  level: ThreatLevel;
  path: string;
}

export interface Feature {
    title: string;
    description: string;
    icon: JSX.Element;
    premium?: boolean;
}

export interface ScanHistoryEntry {
  id: string;
  timestamp: number;
  threatsFound: number;
}
