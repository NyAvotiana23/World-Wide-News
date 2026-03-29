-- Insert default admin user (idempotent)
INSERT IGNORE INTO `user` (name, password) VALUES ('admin', 'admin');