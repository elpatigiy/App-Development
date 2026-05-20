import { createClient } from '@insforge/sdk';

/**
 * InsForge SDK Client Initialization
 * Used for database, auth, and storage operations.
 */
export const insforge = createClient({
  baseUrl: 'https://tf66hdvr.us-east.insforge.app',
  anonKey: 'ik_69b40580510c2848cac4fcb8c901278c' // Using the provided API Key as the anon key for now
});
