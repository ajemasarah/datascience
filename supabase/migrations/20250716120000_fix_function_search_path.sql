/*
# [Fix Function Search Path]
This migration explicitly sets the `search_path` for the `handle_new_user` function. This is a security best practice to prevent potential schema-hijacking attacks by ensuring the function only looks for objects in the specified schemas.

## Query Description: This operation modifies an existing database function to enhance security. It is a safe, non-destructive change and has no impact on existing data.

## Metadata:
- Schema-Category: ["Safe"]
- Impact-Level: ["Low"]
- Requires-Backup: false
- Reversible: true

## Structure Details:
- Modifies function: `public.handle_new_user`

## Security Implications:
- RLS Status: [N/A]
- Policy Changes: [No]
- Auth Requirements: [N/A]
- Mitigates: `Function Search Path Mutable` warning.

## Performance Impact:
- Indexes: [N/A]
- Triggers: [N/A]
- Estimated Impact: [None]
*/
ALTER FUNCTION public.handle_new_user() SET search_path = public;
