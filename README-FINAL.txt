Blooming Beauty — final production package

- Branding, splash logo, app icons, WhatsApp number, storage keys, and internal names were changed to Blooming Beauty.
- Supabase configuration uses the supplied project and Publishable Key.
- setup-supabase.sql now creates every required table, policy, index, and media bucket for a new project.
- The admin panel controls products, stock, categories, ads, homepage layout, site settings, and orders.
- Images are compressed to WebP before upload. Ads accept images or video.
- Site settings, categories, and ads are shared through Supabase on all devices.
- Product deletion also removes its uploaded product images.

Before publishing, follow README-SUPABASE.txt and run setup-supabase.sql once.
