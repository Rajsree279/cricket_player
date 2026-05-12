create table users(
  id uuid references auth.users(id) primary key,
  name text,
  email text,
  created_at timestamp with time zone default now()
);
