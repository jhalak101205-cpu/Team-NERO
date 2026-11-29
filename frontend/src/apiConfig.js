/**
 * Centralized API configuration for BhumiNexus.
 * Uses VITE_API_BASE_URL in production deployments (e.g. Vercel -> Hugging Face Spaces),
 * and falls back to dynamically matching the client's current hostname on port 8000 for local/LAN development.
 */
export const API_BASE_URL = (import.meta.env.VITE_API_BASE_URL || (
  typeof window !== 'undefined' && window.location.hostname
    ? `http://${window.location.hostname}:8000`
    : 'http://localhost:8000'
)).replace(/\/+$/, '');

export default API_BASE_URL;
