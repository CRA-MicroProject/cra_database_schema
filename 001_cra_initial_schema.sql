-- ======================================
-- TERMS TABLE
-- ======================================

CREATE TABLE terms (
    term_id SERIAL PRIMARY KEY,
    original_term VARCHAR(255) NOT NULL,
    original_description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT terms_original_term_unique UNIQUE (original_term)
);



-- ======================================
-- LANGUAGES TABLE
-- ======================================

CREATE TABLE languages (
    locale_code VARCHAR(10) PRIMARY KEY,
    language_name_english VARCHAR(100) NOT NULL,
    language_name_native VARCHAR(100) NOT NULL,
    CONSTRAINT languages_locale_code_unique UNIQUE (locale_code)
);



-- ======================================
-- TRANSLATIONS TABLE
-- ======================================

CREATE TABLE translations (
    translation_id SERIAL PRIMARY KEY,
    term_id INT NOT NULL REFERENCES terms(term_id),
    locale_code VARCHAR(10) NOT NULL REFERENCES languages(locale_code),
    translated_term VARCHAR(255) NOT NULL,
    translated_description TEXT NOT NULL,
    verified_by VARCHAR(255),
    translation_datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT translations_term_locale_unique UNIQUE (term_id, locale_code)
);