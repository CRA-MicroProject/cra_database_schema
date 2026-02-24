INSERT INTO languages (locale_code, language_name_english, language_name_native)
VALUES
  ('pt-BR', 'Portuguese (Brazil)', 'Português'),
  ('mn', 'Mongolian', 'Монгол хэл')
ON CONFLICT (locale_code) DO NOTHING;