-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Sites Table
CREATE TABLE IF NOT EXISTS sites (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Locations Table (Recursive for Tree Structure)
CREATE TABLE IF NOT EXISTS locations (
    id SERIAL PRIMARY KEY,
    site_id INTEGER REFERENCES sites(id) ON DELETE CASCADE,
    parent_id INTEGER REFERENCES locations(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(50), -- 'region', 'zone', 'area'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Devices/Cameras Table
CREATE TABLE IF NOT EXISTS channels (
    id SERIAL PRIMARY KEY,
    site_id INTEGER REFERENCES sites(id) ON DELETE CASCADE,
    location_id INTEGER REFERENCES locations(id) ON DELETE SET NULL,
    name VARCHAR(100) NOT NULL,
    rtsp_url VARCHAR(255),
    status VARCHAR(20) DEFAULT 'OFFLINE', -- 'ONLINE', 'OFFLINE'
    configuration_type INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- User-Site Mapping
CREATE TABLE IF NOT EXISTS user_sites (
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    site_id INTEGER REFERENCES sites(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, site_id)
);

-- Insert Mock Data
INSERT INTO users (username, email, password_hash) VALUES 
('admin', 'admin@traffic-guardian.com', 'hash_placeholder');

INSERT INTO sites (name, description) VALUES 
('Main Campus', 'Headquarters Surveillance');

INSERT INTO locations (site_id, parent_id, name, type) VALUES 
(1, NULL, 'Building A', 'building'),
(1, 1, 'Floor 1', 'floor'),
(1, 2, 'Lobby', 'zone');

INSERT INTO channels (site_id, location_id, name, rtsp_url, status) VALUES 
(1, 3, 'Lobby Cam 1', 'rtsp://mock-stream', 'ONLINE'),
(1, 3, 'Entrance Cam', 'rtsp://mock-stream', 'ONLINE');

INSERT INTO user_sites (user_id, site_id) VALUES (1, 1);

-- Create Events Table (For Cortex & Search)
CREATE TABLE IF NOT EXISTS events (
    id SERIAL PRIMARY KEY,
    site_id INTEGER REFERENCES sites(id) ON DELETE CASCADE,
    channel_id INTEGER REFERENCES channels(id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL, -- 'intrusion', 'fire', 'congestion'
    timestamp BIGINT NOT NULL,
    metadata JSONB, -- Stores bounding boxes {x, y, w, h}
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
