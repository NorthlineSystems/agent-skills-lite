---
name: vibe-shield
description: Pre-deploy security review for AI-built Next.js, Supabase, and Stripe apps. Catches missing RLS, USING (true) write policies, service_role leaks, and unverified Stripe webhooks.
---

# Vibe Shield (Lite)

Run these checks locally before shipping any AI-generated full-stack code.

## Mandatory Checks

1. **Client-Side Secret Leaks**
   - Reject `SUPABASE_SERVICE_ROLE_KEY`, `STRIPE_SECRET_KEY`, `OPENAI_API_KEY`, or any `sk_live_` / `sk_test_` value inside `NEXT_PUBLIC_*`, `VITE_*`, or client components (`"use client"`).
2. **Supabase Row Level Security (RLS)**
   - Every table storing user data must execute `ALTER TABLE <name> ENABLE ROW LEVEL SECURITY;`.
   - Reject `FOR INSERT`, `FOR UPDATE`, `FOR DELETE`, or `FOR ALL` policies using `USING (true)` or `WITH CHECK (true)`. Scope policies explicitly to `auth.uid() = user_id`.
3. **Stripe Webhook Signature Verification**
   - Every Stripe webhook route must read the raw body (`await req.text()`) and verify `stripe-signature` with `stripe.webhooks.constructEvent(rawBody, sig, process.env.STRIPE_WEBHOOK_SECRET!)` before parsing or updating database state.
4. **Output Format**
   - Report findings as `[SEVERITY] RULE_ID file:line — issue`, then output the minimal patched diff.

*Technical pre-install check — not a substitute for a formal security audit.*
