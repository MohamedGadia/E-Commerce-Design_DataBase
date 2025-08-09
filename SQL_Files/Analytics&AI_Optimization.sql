CREATE SCHEMA insights;

-- User Behavior Tracking
CREATE TABLE insights.user_sessions (
    session_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES platform.users(user_id),
    device_id VARCHAR(100),
    ip_address INET,
    user_agent VARCHAR(512),
    geo_location JSONB,
    entered_at TIMESTAMPTZ DEFAULT NOW(),
    exited_at TIMESTAMPTZ
);

-- Product Recommendations
CREATE TABLE insights.recommendations (
    recommendation_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES platform.users(user_id),
    variant_id UUID REFERENCES catalog.product_variants(variant_id),
    source VARCHAR(50), 
    score DECIMAL(5,4),
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Dynamic Pricing Algorithm Logs
CREATE TABLE insights.price_adjustments (
    adjustment_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    variant_id UUID REFERENCES catalog.product_variants(variant_id),
    original_price NUMERIC(10,2) NOT NULL,
    new_price NUMERIC(10,2) NOT NULL,
    reason VARCHAR(100),
    algorithm_version VARCHAR(50),
    created_at TIMESTAMPTZ DEFAULT NOW()
);