CREATE SCHEMA commerce;

-- Shopping Carts
CREATE TABLE commerce.carts(
	cart_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	user_id UUID REFERENCES platform.users(user_id),
	session_id VARCHAR(100),
	is_gest BOOLEAN DEFAULT TRUE,
	expires_at TIMESTAMPTZ DEFAULT (NOW() + INTERVAL '30 days'),
	created_at TIMESTAMPTZ DEFAULT NOW(),
	updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Cart Items
CREATE TABLE commerce.cart_item(
	cart_item_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	cart_id UUID REFERENCES commerce.carts(cart_id),
	variant_id UUID REFERENCES catalog.variants(variant_id),
	quantity INT NOT NULL DEFAULT 1,
	customizations JSONB,
	added_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TYPE shipping_status AS ENUM ('pending', 'confirmed', 'processing', 'shipped');

-- Orders (Post-checkout)
CREATE TABLE commerce.orders (
	order_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	user_id UUID REFERENCES platform.users(user_id),
	seller_id UUID REFERENCES platform.sellers(seller_id),
	status shipping_status NOT NULL,
	grand_total NUMERIC(12, 2) NOT NULL,
	tax_ammount NUMERIC(10, 2),
	disconets NUMERIC(10, 2),
	currency VARCHAR(3) DEFAULT 'USD',
	customer_notes TEXT,
	created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Order Items
CREATE TABLE commerce.order_items(
	item_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	order_id UUID REFERENCES commerce.orders(order_id),
	variant_id UUID REFERENCES catalog.product_variants(variant_id),
	quantity INT NOT NULL DEFAULT 1,
	unit_price NUMERIC(10, 2) NOT NULL,
	tax_rate NUMERIC(10, 2),
	discount NUMERIC(10, 2)
);

-- update shipping_status
ALTER TYPE shipping_status ADD VALUE 'dilevered' AFTER 'shipped';
ALTER TYPE shipping_status ADD VALUE 'failed' AFTER 'processing';

--update order_item
ALTER TABLE commerce.order_items
ADD COLUMN fulfilment_status shipping_status NOT NULL,
ADD COLUMN created_at TIMESTAMPTZ DEFAULT NOW();

--
CREATE TYPE payment_method AS ENUM ('cash','credit_card', 'paypal');
CREATE TYPE payment_status AS ENUM ('pending', 'failed', 'completed');

--payments
CREATE TABLE commerce.payments(
	payment_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
	order_id UUID REFERENCES commerce.orders(order_id),
	amount NUMERIC(10, 2) NOT NULL,
	currenct VARCHAR(3),
	pay_method payment_method NOT NULL,
	pay_status payment_status NOT NULL,
	processed_at TIMESTAMPTZ,
	created_at TIMESTAMPTZ DEFAULT NOW()
);





