CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE SCHEMA platform;

-- Stores registered companies linked to sellers
CREATE TABLE platform.companies(
    company_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    incorporation_date DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    company_metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Stores platform user accounts and authentication details
CREATE TABLE platform.users(
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) NOT NULL UNIQUE,
    passowrd_hash VARCHAR(512) NOT NULL,
    phone VARCHAR(20),
    is_email_verified BOOLEAN DEFAULT FALSE,
    is_phone_verified BOOLEAN DEFAULT FALSE,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0,
    last_login TIMESTAMPTZ,
    status VARCHAR(20) CHECK (status IN ('active', 'suspended', 'deleted')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT valid_email CHECK (
        email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+[.][A-Za-z]+$'
    )
);

-- Represents sellers linked to users and optional companies
CREATE TABLE platform.sellers(
    seller_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES platform.users(user_id) UNIQUE,
    company_id UUID REFERENCES platform.companies(company_id),
    store_name VARCHAR(50) NOT NULL UNIQUE,
    store_description TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    approval_reviewed_by UUID REFERENCES platform.users(user_id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tracks seller subscription plans and payment details
CREATE TABLE subscriptions(
    subscription_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    seller_id UUID REFERENCES platform.sellers(seller_id),
    plan_id VARCHAR(100) NOT NULL,
    starts_at TIMESTAMPTZ NOT NULL,
    end_at TIMESTAMPTZ,
    is_active BOOLEAN DEFAULT TRUE,
    payment_method_id VARCHAR(100),
    auto_renew BOOLEAN DEFAULT TRUE,
    last_payment_date TIMESTAMPTZ
);
