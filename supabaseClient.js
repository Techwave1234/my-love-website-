// Reusable Supabase client for the birthday site.
// For a no-build static site, keys are embedded in index.html.
// For a bundled app, read them from env (VITE_SUPABASE_URL / NEXT_PUBLIC_SUPABASE_URL).
import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm';

const SUPABASE_URL = 'https://kiipbtdsoftjxhrophjn.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_hWMECFOTB8ltUfljEbcOvQ_Gj81A25K';

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
