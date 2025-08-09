CREATE SCHEMA catalog;

-- Product Categories
CREATE TABLE catalog.categories(
	category_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	parent_category_id UUID REFERENCES catalog.categories(category_id),
	name VARCHAR(100) NOT NULL,
	slug VARCHAR(100) NOT NULL,
	description TEXT,
	is_active BOOLEAN DEFAULT TRUE,
	sort_order INT DEFAULT 0,
	created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TYPE attribute_data_type AS ENUM ('text','number','boolean','date');

-- Product Attributes (Color, Size, Material, etc.)
CREATE TABLE catalog.attributes (
  attribute_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(100) NOT NULL UNIQUE,
  data_type attribute_data_type NOT NULL,
  is_filterable BOOLEAN DEFAULT FALSE,
  is_variant_attr BOOLEAN DEFAULT FALSE
);

-- Products Base Table
CREATE TABLE catalog.products(
	product_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	seller_id UUID REFERENCES platform.sellers(seller_id) ON DELETE CASCADE,
	category_id UUID REFERENCES catalog.categories(category_id),
	name VARCHAR(100) NOT NULL,
	description TEXT,
	brand VARCHAR(100),
	is_active BOOLEAN DEFAULT TRUE,
	requires_shipping BOOLEAN DEFAULT TRUE,
	created_at TIMESTAMPTZ DEFAULT NOW(),
	updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Product Variations (SKUs)
CREATE TABLE catalog.variants(
	variant_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	product_id UUID REFERENCES catalog.products(product_id) ON DELETE CASCADE,
	sku VARCHAR(100) NOT NULL UNIQUE,
	barcode VARCHAR(100) NOT NULL,
	price NUMERIC(10, 2) NOT NULL,
	sales_price NUMERIC(10, 2) NOT NULL,
	cost_price NUMERIC(10, 2) NOT NULL,
	weights_grams INT,
	stock_quantity INT NOT NULL DEFAULT 0,
	low_stock_thershold INT DEFAULT 10,
	is_active BOOLEAN DEFAULT TRUE,
	created_at TIMESTAMPTZ DEFAULT NOW()
);
-- Rename table variants(old name)
ALTER TABLE catalog.variants
RENAME TO product_variants;

CREATE TABLE catalog.inventory_logs(
	log_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	variant_id UUID REFERENCES catalog.product_variants(variant_id),
	change_quantity INT NOT NULL,
	event_type VARCHAR(50),
	note VARCHAR(50),
	logged_by UUID REFERENCES platform.users(user_id),
	created_at TIMESTAMPTZ DEFAULT NOW()
);