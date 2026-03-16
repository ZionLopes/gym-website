// =============================================
//  SUPABASE CONFIG — js/supabase.js
//  Replace the two values below with your own
//  from: Supabase Dashboard → Settings → API
// =============================================

import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

const SUPABASE_URL  = 'https://hhjfmikyowprlfdxsywy.supabase.co'; // ← Project Settings → General → Reference ID
const SUPABASE_KEY  = 'sb_publishable_vh8WlPJGgYGF8NKS7ig8Ig_PO1Or1W6';           // ← Project Settings → API Keys → Publishable key

export const supabase = createClient(SUPABASE_URL, SUPABASE_KEY);
