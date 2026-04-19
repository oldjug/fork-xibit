/**
 * Shared types for art submission pipeline
 */

export type SubmissionStatus =
    | 'RECEIVED'
    | 'PROCESSING'
    | 'NEEDS_FIX_BLUR'
    | 'NEEDS_FIX_RESOLUTION'
    | 'NEEDS_REVIEW_STOLEN'
    | 'BLACKLISTED'
    | 'READY';

export type StolenDecision = 'CLEAN' | 'NEEDS_REVIEW' | 'STOLEN_LIKELY';

export type NotificationChannel = 'platform' | 'email' | 'onchain';

export interface ArtSubmission {
    id: string;
    user_id: string;
    source_image_url: string;
    processed_image_url?: string | null;
    status: SubmissionStatus;
    width?: number | null;
    height?: number | null;
    sharpness_score?: number | null;
    is_blurry?: boolean | null;
    too_small?: boolean | null;
    stolen_decision?: StolenDecision | null;
    stolen_confidence?: number | null;
    reverse_search?: Record<string, any> | null;
    uniqueness_score?: number | null;
    uniqueness?: Record<string, any> | null;
    color?: Record<string, any> | null;
    listing_metadata?: Record<string, any> | null;
    enhancement?: Record<string, any> | null;
    result_destination?: Record<string, any> | null;
    created_at: string;
    updated_at: string;
}

export interface ArtSubmissionEvent {
    id: number;
    submission_id: string;
    event_type: string;
    payload?: Record<string, any> | null;
    created_at: string;
}

export interface ArtBlacklist {
    id: number;
    submission_id?: string | null;
    image_sha256?: string | null;
    reason: string;
    evidence?: Record<string, any> | null;
    created_at: string;
}

export interface ArtImageIndex {
    image_id: string;
    submission_id: string;
    phash?: string | null;
    embedding?: number[] | null;
    width?: number | null;
    height?: number | null;
    created_at: string;
}

export interface ArtNotification {
    id: number;
    submission_id: string;
    user_id: string;
    channel: NotificationChannel;
    payload: Record<string, any>;
    sent: boolean;
    error?: string | null;
    created_at: string;
    sent_at?: string | null;
}

export interface SubmissionMessage {
    submissionId: string;
}

export interface ResultDestination {
    type: 'webhook';
    url: string;
    secret_id?: string;
}


