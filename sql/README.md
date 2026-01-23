Supabase schema for Parenting Digital

How to apply

1. Open your Supabase project dashboard: https://app.supabase.com
2. Select your project (frbzhpfnwxcosygtnywo)
3. Open 'SQL Editor' -> 'New query'
4. Copy the entire contents of `sql/supabase_schema.sql` and paste into the editor
5. Run the query (Run)

Notes
- The file enables the `pgcrypto` extension (for gen_random_uuid). If you don't have permission to create extensions in your project, ask a project admin.
- The schema creates user-owned tables and applies Row Level Security (RLS).
- `profiles` is linked to `auth.users(id)` so profile rows will be associated with Supabase Auth users.

After applying
- Register a user via the app; the app will attempt to upsert a row in `profiles` automatically.
- Use Supabase Table Editor to inspect `profiles`, `children`, `development_notes`, etc.

App integration examples (Dart/Supabase):

- Add child
```
final child = {
  'user_id': supabase.auth.currentUser!.id,
  'name': 'Budi',
  'nickname': 'Bud',
  'birth_date': '2020-05-01',
  'gender': 'Laki-laki'
};
final res = await supabase.from('children').insert(child).select().single();
```

- List children for current user
```
final res = await supabase.from('children').select().eq('user_id', supabase.auth.currentUser!.id);
```

- Add development note
```
final note = {
  'user_id': supabase.auth.currentUser!.id,
  'child_id': '<child-uuid>',
  'title': 'Tertawa pertamanya',
  'description': 'Catatan milestone',
  'achieved_date': '2024-05-20'
};
await supabase.from('development_notes').insert(note);
```

Security
- The SQL file enables RLS and creates policies that allow only the authenticated owner to manage their rows for private tables.

If you want, I can now:
- apply the SQL to your Supabase project (requires you to paste & run it in the dashboard),
- or update the Flutter screens (`add_child_screen.dart` and development note screen) to call Supabase and persist data. 
