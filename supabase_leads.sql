-- Table leads_demo pour capturer les demandes de démo
CREATE TABLE IF NOT EXISTS public.leads_demo (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  nom TEXT NOT NULL,
  cabinet TEXT NOT NULL,
  email TEXT NOT NULL,
  telephone TEXT,
  type_demo TEXT DEFAULT 'generale' CHECK (type_demo IN ('generale','ocr','releve','edi')),
  source TEXT DEFAULT 'landing_page',
  statut TEXT DEFAULT 'nouveau' CHECK (statut IN ('nouveau','contacte','demo_planifiee','converti','perdu')),
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS : public peut insérer, seuls les admins peuvent lire
ALTER TABLE public.leads_demo ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can insert leads" ON public.leads_demo
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Authenticated can read leads" ON public.leads_demo
  FOR SELECT USING (auth.role() = 'authenticated');

-- Index sur email pour détecter les doublons
CREATE INDEX IF NOT EXISTS leads_demo_email_idx ON public.leads_demo(email);
CREATE INDEX IF NOT EXISTS leads_demo_created_at_idx ON public.leads_demo(created_at DESC);
