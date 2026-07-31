// ============================================================
// ANSTRO — shared configuration
// This is the ONLY file you should need to edit.
//
// 1. Create a free project at https://supabase.com
// 2. In your project: Settings → API
// 3. Copy "Project URL" and paste it below as SUPABASE_URL
//    (just the origin — https://xxxx.supabase.co — with no /rest/v1
//    on the end; the client appends that itself)
// 4. Copy the "anon public" key and paste it below as SUPABASE_ANON_KEY
//    (This key is SAFE to expose in browser code — it's designed
//    to be public. Never paste your "service_role" secret key here.)
// ============================================================

window.ANSTRO_CONFIG = {
  SUPABASE_URL: "https://rgyqezdxkuhglymfukpo.supabase.co",
  SUPABASE_ANON_KEY: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJneXFlemR4a3VoZ2x5bWZ1a3BvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODU0NzcxMzcsImV4cCI6MjEwMTA1MzEzN30.dPJPBvA6SwOZo8fFhvZyePjX2tgIH-YIT8D-_W_5saU"
};

// Detects whether the two lines above have actually been filled in.
window.ANSTRO_CONFIGURED =
  !window.ANSTRO_CONFIG.SUPABASE_URL.includes("PASTE_YOUR") &&
  !window.ANSTRO_CONFIG.SUPABASE_ANON_KEY.includes("PASTE_YOUR");
