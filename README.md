# EMOTEHUB

**Every emote. Every stream.** A Chrome extension and web platform for sharing emotes across Kick communities.

## MVP foundation
- Chrome Manifest V3 extension with an emote picker.
- Kick chat integration for inserting EMOTEHUB shortcodes and rendering known codes for extension users.
- Universal and streamer-approved sharing modes in the data model.
- API service and Supabase schema.
- Creator dashboard starter.

Kick chat does not natively understand third-party image emotes. EMOTEHUB sends a shortcode as ordinary chat text; other EMOTEHUB installations render recognized shortcodes locally. Users without the extension see the shortcode. The extension does not bypass Kick permissions, moderation, rate limits, or chat restrictions.

## Quick start
1. Install Node.js 20+.
2. Run `npm install` then `npm run dev:api`.
3. Open `chrome://extensions`, enable Developer mode, choose Load unpacked, and select `apps/extension`.
4. Open a Kick channel and use the extension popup.

The initial catalog is a local demo. Persistent accounts, uploads and approval workflows require Supabase configuration and further implementation. Never expose a Supabase service-role key in the extension or dashboard.

## Structure
- `apps/extension` — Chrome extension.
- `apps/dashboard` — creator dashboard.
- `apps/api` — API service.
- `supabase/schema.sql` — initial database schema.

Only upload artwork you own or are authorized to redistribute. Kick's UI can change, so chat selectors require ongoing compatibility testing.