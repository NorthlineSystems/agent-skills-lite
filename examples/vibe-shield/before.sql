-- Raw AI-generated Supabase migration (UNSAFE)
CREATE TABLE orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  amount_cents integer NOT NULL,
  status text DEFAULT 'pending'
);

ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- Permissive policy lets any authenticated or anon client overwrite any row
CREATE POLICY "allow_all_orders" ON orders
  FOR ALL USING (true) WITH CHECK (true);
