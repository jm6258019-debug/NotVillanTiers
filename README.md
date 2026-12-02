# NotVillan Tiers

A black/red Minecraft PvP tier-list starter site with public rankings, player search, mode filters, tier tags, Discord sign-in, and a staff-only management panel.

## Preview locally

1. Install Node.js (LTS).
2. Extract this folder.
3. On Windows, double-click `START-WEBSITE.bat` for the easiest launch. Alternatively, in this folder run:
   ```bash
   npm install
   npm run dev
   ```
4. Open the local address printed by Vite.

Without Supabase credentials, the site runs in **preview mode** with sample entries. Changes are not shared or saved.

## Make it live and shared (free-tier setup)

### 1. Create the database
1. Create a project at https://supabase.com.
2. Open **SQL Editor** and run all of `supabase/schema.sql`.
3. In **Project Settings → API**, copy the Project URL and anon/public key.

### 2. Enable Discord login
1. In Supabase, open **Authentication → Providers → Discord** and enable it.
2. Create a Discord application at https://discord.com/developers/applications.
3. In the Discord application, add the OAuth redirect URL shown by Supabase's Discord provider setup.
4. Copy the Discord Client ID and Client Secret into Supabase's Discord provider settings.
5. In Supabase **Authentication → URL Configuration**, add your local URL for testing and your deployed Vercel URL after deployment.

### 3. Configure the app
1. Copy `.env.example` to `.env`.
2. Fill in `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.
3. Restart `npm run dev`.

### 4. Give staff permission
1. Open the site and sign in with Discord using each staff account once.
2. In Supabase **Authentication → Users**, find that account and copy its UUID.
3. In SQL Editor, run:
   ```sql
   insert into public.staff(user_id) values ('THE-USER-UUID');
   ```
4. Only those UUIDs can publish, update, or delete tiers. Never put a Supabase service-role key in this website.

### 5. Publish the website
1. Push this project to a GitHub repository.
2. Import the repository at https://vercel.com.
3. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in Vercel project environment variables.
4. Deploy. Share the Vercel URL in your Discord server.

## Notes
- Supabase Row Level Security protects write operations; public users can only read the tier list.
- Current starter leaderboard sorts by tier order and shows sample rows until Supabase is configured.
- Player names are text labels; this starter does not verify Minecraft account ownership.
- This is an independent community project and is not affiliated with Mojang, Microsoft, or MCTiers.
