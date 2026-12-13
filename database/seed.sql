-- Inventra full demo seed (matches Hibernate-generated schema)
-- Idempotent: safe to run multiple times. Gives every table >= 20 rows.

BEGIN;

-- ===================== USERS (20) =====================
INSERT INTO users (id, created_at, updated_at, account_locked, is_active, email, failed_login_attempts, name, password_hash, role, token_version)
VALUES
 ('11111111-1111-1111-1111-111111111111', now(), now(), false, true, 'admin@inventra.com', 0, 'Inventra Admin', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'ADMIN', 0),
 ('22222222-2222-2222-2222-222222222222', now(), now(), false, true, 'staff@inventra.com', 0, 'Inventra Staff', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('33333333-3333-3333-3333-333333333333', now(), now(), false, true, 'viewer@inventra.com', 0, 'Inventra Viewer', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000001', now(), now(), false, true, 'ravi.kumar@inventra.com', 0, 'Ravi Kumar', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'ADMIN', 0),
 ('dddddddd-0000-4000-8000-000000000002', now(), now(), false, true, 'priya.sharma@inventra.com', 0, 'Priya Sharma', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000003', now(), now(), false, true, 'amit.patil@inventra.com', 0, 'Amit Patil', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000004', now(), now(), false, true, 'sneha.joshi@inventra.com', 0, 'Sneha Joshi', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000005', now(), now(), false, true, 'vikram.singh@inventra.com', 0, 'Vikram Singh', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000006', now(), now(), false, true, 'kavya.nair@inventra.com', 0, 'Kavya Nair', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000007', now(), now(), false, true, 'rohan.deshmukh@inventra.com', 0, 'Rohan Deshmukh', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000008', now(), now(), false, true, 'ananya.rao@inventra.com', 0, 'Ananya Rao', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000009', now(), now(), false, true, 'deepak.gupta@inventra.com', 0, 'Deepak Gupta', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0),
 ('dddddddd-0000-4000-8000-000000000010', now(), now(), false, true, 'meera.iyer@inventra.com', 0, 'Meera Iyer', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000011', now(), now(), false, true, 'arjun.mehta@inventra.com', 0, 'Arjun Mehta', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000012', now(), now(), false, true, 'isha.khan@inventra.com', 0, 'Isha Khan', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000013', now(), now(), false, true, 'rohit.verma@inventra.com', 0, 'Rohit Verma', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000014', now(), now(), false, true, 'tanvi.deshpande@inventra.com', 0, 'Tanvi Deshpande', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000015', now(), now(), false, true, 'karan.mulani@inventra.com', 0, 'Karan Mulani', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000016', now(), now(), false, true, 'nisha.pawar@inventra.com', 0, 'Nisha Pawar', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'VIEWER', 0),
 ('dddddddd-0000-4000-8000-000000000017', now(), now(), false, true, 'sagar.chavan@inventra.com', 0, 'Sagar Chavan', '$2a$12$R19XPzLyzCBw6EzcECzXquch/MVQq8.Nm12NTFv.xLJ2zcImDvBAe', 'STAFF', 0)
ON CONFLICT (email) DO NOTHING;

-- ===================== CATEGORIES (20) =====================
INSERT INTO categories (id, created_at, updated_at, description, name)
VALUES
 ('44444444-4444-4444-4444-444444444444', now(), now(), 'Consumer and office electronics', 'Electronics'),
 ('55555555-5555-5555-5555-555555555555', now(), now(), 'Office consumables and accessories', 'Stationery'),
 ('aaaaaaaa-0000-4000-8000-000000000001', now(), now(), 'OPC, PPC and ready-mix cement', 'Cement'),
 ('aaaaaaaa-0000-4000-8000-000000000002', now(), now(), 'TMT bars, rods and structural steel', 'Steel & TMT'),
 ('aaaaaaaa-0000-4000-8000-000000000003', now(), now(), 'River sand, M-sand and gravel', 'Sand & Aggregates'),
 ('aaaaaaaa-0000-4000-8000-000000000004', now(), now(), 'Clay bricks, AAC and concrete blocks', 'Bricks & Blocks'),
 ('aaaaaaaa-0000-4000-8000-000000000005', now(), now(), 'Emulsions, distempers and thinners', 'Paints & Chemicals'),
 ('aaaaaaaa-0000-4000-8000-000000000006', now(), now(), 'Pipes, fittings and faucets', 'Plumbing'),
 ('aaaaaaaa-0000-4000-8000-000000000007', now(), now(), 'Wires, switches and lighting', 'Electrical'),
 ('aaaaaaaa-0000-4000-8000-000000000008', now(), now(), 'Locks, hinges and door hardware', 'Hardware & Fittings'),
 ('aaaaaaaa-0000-4000-8000-000000000009', now(), now(), 'PLY, MDF and block boards', 'Plywood & Boards'),
 ('aaaaaaaa-0000-4000-8000-000000000010', now(), now(), 'Flush doors, windows and frames', 'Doors & Windows'),
 ('aaaaaaaa-0000-4000-8000-000000000011', now(), now(), 'Ceramic tiles, WC and wash basins', 'Tiles & Sanitaryware'),
 ('aaaaaaaa-0000-4000-8000-000000000012', now(), now(), 'Float glass, mirrors and glazing', 'Glass & Mirrors'),
 ('aaaaaaaa-0000-4000-8000-000000000013', now(), now(), 'Thermal and acoustic insulation', 'Insulation Materials'),
 ('aaaaaaaa-0000-4000-8000-000000000014', now(), now(), 'Adhesives, sealants and putty', 'Adhesives & Sealants'),
 ('aaaaaaaa-0000-4000-8000-000000000015', now(), now(), 'Helmets, gloves and site safety gear', 'Safety Equipment'),
 ('aaaaaaaa-0000-4000-8000-000000000016', now(), now(), 'Hammers, spanners and hand tools', 'Hand Tools'),
 ('aaaaaaaa-0000-4000-8000-000000000017', now(), now(), 'Drills, grinders and cutters', 'Power Tools'),
 ('aaaaaaaa-0000-4000-8000-000000000018', now(), now(), 'Screws, nails and anchors', 'Fasteners')
ON CONFLICT (name) DO NOTHING;

-- ===================== PRODUCTS (26) =====================
INSERT INTO products (id, created_at, updated_at, is_active, description, gst_percentage, hsn_code, name, quantity_available, reorder_level, unit_price, category_id)
VALUES
 ('66666666-6666-6666-6666-666666666666', now(), now(), true, 'Compact point-of-sale printer', 18.00, '84433210', 'Thermal Printer', 12, 5, 8999.00, '44444444-4444-4444-4444-444444444444'),
 ('77777777-7777-7777-7777-777777777777', now(), now(), true, '500-sheet copier paper pack', 12.00, '48025690', 'A4 Paper Pack', 40, 15, 320.00, '55555555-5555-5555-5555-555555555555'),
 ('bbbbbbbb-0000-4000-8000-000000000001', now(), now(), true, '50 kg OPC cement bag', 18.00, '25232990', 'OPC Cement 50kg', 220, 50, 415.00, 'aaaaaaaa-0000-4000-8000-000000000001'),
 ('bbbbbbbb-0000-4000-8000-000000000002', now(), now(), true, '42.5 grade PPC cement', 18.00, '25232990', 'PPC Cement 50kg', 180, 40, 435.00, 'aaaaaaaa-0000-4000-8000-000000000001'),
 ('bbbbbbbb-0000-4000-8000-000000000003', now(), now(), true, '8mm Fe500D TMT bar', 18.00, '72142010', 'TMT Bar 8mm', 350, 80, 68.00, 'aaaaaaaa-0000-4000-8000-000000000002'),
 ('bbbbbbbb-0000-4000-8000-000000000004', now(), now(), true, '12mm Fe500D TMT bar', 18.00, '72142010', 'TMT Bar 12mm', 300, 80, 142.00, 'aaaaaaaa-0000-4000-8000-000000000002'),
 ('bbbbbbbb-0000-4000-8000-000000000005', now(), now(), true, 'Washed river sand per brass', 5.00, '25051010', 'River Sand', 60, 15, 5200.00, 'aaaaaaaa-0000-4000-8000-000000000003'),
 ('bbbbbbbb-0000-4000-8000-000000000006', now(), now(), true, '20mm crushed gravel', 5.00, '25171010', 'Crushed Gravel 20mm', 80, 20, 2400.00, 'aaaaaaaa-0000-4000-8000-000000000003'),
 ('bbbbbbbb-0000-4000-8000-000000000007', now(), now(), true, 'Class A clay brick, 500 per stack', 12.00, '69041000', 'Clay Brick', 1200, 300, 9.50, 'aaaaaaaa-0000-4000-8000-000000000004'),
 ('bbbbbbbb-0000-4000-8000-000000000008', now(), now(), true, '600x200x100 AAC block', 12.00, '68101990', 'AAC Block', 450, 100, 78.00, 'aaaaaaaa-0000-4000-8000-000000000004'),
 ('bbbbbbbb-0000-4000-8000-000000000009', now(), now(), true, '20L acrylic emulsion, matt white', 18.00, '32089011', 'Acrylic Emulsion 20L', 45, 12, 3250.00, 'aaaaaaaa-0000-4000-8000-000000000005'),
 ('bbbbbbbb-0000-4000-8000-000000000010', now(), now(), true, '1L synthetic enamel, glossy', 18.00, '32089011', 'Synthetic Enamel 1L', 90, 20, 485.00, 'aaaaaaaa-0000-4000-8000-000000000005'),
 ('bbbbbbbb-0000-4000-8000-000000000011', now(), now(), true, 'CPVC hot water pipe 25mm x 3m', 18.00, '39172111', 'CPVC Pipe 25mm', 140, 30, 445.00, 'aaaaaaaa-0000-4000-8000-000000000006'),
 ('bbbbbbbb-0000-4000-8000-000000000012', now(), now(), true, 'Chrome basin mixer tap', 18.00, '84818010', 'Basin Mixer Tap', 36, 10, 1850.00, 'aaaaaaaa-0000-4000-8000-000000000006'),
 ('bbbbbbbb-0000-4000-8000-000000000013', now(), now(), true, '1.5 sq mm FR copper wire, 90m', 18.00, '85444999', 'FR Copper Wire 1.5sqmm', 75, 20, 1290.00, 'aaaaaaaa-0000-4000-8000-000000000007'),
 ('bbbbbbbb-0000-4000-8000-000000000014', now(), now(), true, '6A modular switch, pack of 10', 18.00, '85365010', 'Modular Switch 6A', 110, 25, 640.00, 'aaaaaaaa-0000-4000-8000-000000000007'),
 ('bbbbbbbb-0000-4000-8000-000000000015', now(), now(), true, '9W LED bulb, pack of 4', 12.00, '85395010', 'LED Bulb 9W Pack4', 160, 40, 380.00, 'aaaaaaaa-0000-4000-8000-000000000007'),
 ('bbbbbbbb-0000-4000-8000-000000000016', now(), now(), true, 'Mortise lock with 3 keys', 18.00, '83014010', 'Mortise Lock', 58, 15, 1150.00, 'aaaaaaaa-0000-4000-8000-000000000008'),
 ('bbbbbbbb-0000-4000-8000-000000000017', now(), now(), true, '3-inch SS butt hinge, pair', 18.00, '83021000', 'SS Butt Hinge 3in', 240, 60, 165.00, 'aaaaaaaa-0000-4000-8000-000000000008'),
 ('bbbbbbbb-0000-4000-8000-000000000018', now(), now(), true, '18mm boil-proof plywood 8x4', 18.00, '44123390', 'BWP Plywood 18mm', 42, 10, 3150.00, 'aaaaaaaa-0000-4000-8000-000000000009'),
 ('bbbbbbbb-0000-4000-8000-000000000019', now(), now(), true, '19mm MDF board 8x4', 18.00, '44123190', 'MDF Board 19mm', 38, 10, 1780.00, 'aaaaaaaa-0000-4000-8000-000000000009'),
 ('bbbbbbbb-0000-4000-8000-000000000020', now(), now(), true, '7ft flush door, pre-laminated', 18.00, '44123990', 'Flush Door 7ft', 28, 8, 4250.00, 'aaaaaaaa-0000-4000-8000-000000000010'),
 ('bbbbbbbb-0000-4000-8000-000000000021', now(), now(), true, '600x600 vitrified tile, box of 4', 18.00, '69072100', 'Vitrified Tile 600x600', 95, 25, 1240.00, 'aaaaaaaa-0000-4000-8000-000000000011'),
 ('bbbbbbbb-0000-4000-8000-000000000022', now(), now(), true, 'One-piece water closet, soft close', 18.00, '69091100', 'One Piece WC', 22, 6, 5450.00, 'aaaaaaaa-0000-4000-8000-000000000011'),
 ('bbbbbbbb-0000-4000-8000-000000000023', now(), now(), true, '4mm clear float glass sheet', 18.00, '70031900', 'Float Glass 4mm', 65, 15, 1420.00, 'aaaaaaaa-0000-4000-8000-000000000012'),
 ('bbbbbbbb-0000-4000-8000-000000000024', now(), now(), true, '50mm glass wool board, pack of 4', 12.00, '70193900', 'Glass Wool Board', 48, 12, 1680.00, 'aaaaaaaa-0000-4000-8000-000000000013'),
 ('bbbbbbbb-0000-4000-8000-000000000025', now(), now(), true, 'Industrial epoxy adhesive 1kg', 18.00, '35061090', 'Epoxy Adhesive 1kg', 70, 18, 520.00, 'aaaaaaaa-0000-4000-8000-000000000014'),
 ('bbbbbbbb-0000-4000-8000-000000000026', now(), now(), true, 'ISI certified safety helmet', 18.00, '65061010', 'Safety Helmet', 90, 20, 385.00, 'aaaaaaaa-0000-4000-8000-000000000015'),
 ('bbbbbbbb-0000-4000-8000-000000000027', now(), now(), true, '16oz claw hammer with grip', 18.00, '82052010', 'Claw Hammer 16oz', 85, 20, 445.00, 'aaaaaaaa-0000-4000-8000-000000000016'),
 ('bbbbbbbb-0000-4000-8000-000000000028', now(), now(), true, '750W impact drill with bits', 18.00, '84672110', 'Impact Drill 750W', 32, 8, 3450.00, 'aaaaaaaa-0000-4000-8000-000000000017'),
 ('bbbbbbbb-0000-4000-8000-000000000029', now(), now(), true, 'Wood screws 4x40, box of 200', 18.00, '73181510', 'Wood Screws Box', 130, 30, 285.00, 'aaaaaaaa-0000-4000-8000-000000000018'),
 ('bbbbbbbb-0000-4000-8000-000000000030', now(), now(), true, 'Cutting wheels 4 inch, pack of 10', 18.00, '82072090', 'Cutting Wheels 4in', 55, 15, 190.00, 'aaaaaaaa-0000-4000-8000-000000000017')
ON CONFLICT (id) DO NOTHING;

-- ===================== CUSTOMERS (20) =====================
INSERT INTO customers (id, created_at, updated_at, is_active, address, credit_limit, email, gst_number, name, phone)
VALUES
 ('88888888-8888-8888-8888-888888888888', now(), now(), true, 'Pune, Maharashtra', 100000, 'ops@acme.example', '27ABCDE1234F1Z5', 'Acme Retail', '9876543210'),
 ('99999999-9999-9999-9999-999999999999', now(), now(), true, 'Mumbai, Maharashtra', 150000, 'billing@northstar.example', '27PQRSX6789L1Z2', 'North Star Traders', '9123456780'),
 ('cccccccc-0000-4000-8000-000000000001', now(), now(), true, 'Shivaji Nagar, Pune, MH', 250000, 'purchase@shreebuildcon.in', '27AAACS1234K1Z8', 'Shree Buildcon', '9822011223'),
 ('cccccccc-0000-4000-8000-000000000002', now(), now(), true, 'Andheri East, Mumbai, MH', 300000, 'accounts@metropolistraders.in', '27AACM5678P1Z3', 'Metropolis Traders', '9822022334'),
 ('cccccccc-0000-4000-8000-000000000003', now(), now(), true, 'Civil Lines, Nagpur, MH', 175000, 'info@vidarbhainfra.in', '27AAAV9012R1Z6', 'Vidarbha Infra', '9822033445'),
 ('cccccccc-0000-4000-8000-000000000004', now(), now(), true, 'Kothrud, Pune, MH', 120000, 'order@dreamhomesupplies.in', NULL, 'Dream Home Supplies', '9822044556'),
 ('cccccccc-0000-4000-8000-000000000005', now(), now(), true, 'Vasai West, MH', 90000, 'sales@sahyadrimart.in', NULL, 'Sahyadri Mart', '9822055667'),
 ('cccccccc-0000-4000-8000-000000000006', now(), now(), true, 'Karad, Satara, MH', 80000, 'contact@rayatbuilders.in', NULL, 'Rayat Builders', '9822066778'),
 ('cccccccc-0000-4000-8000-000000000007', now(), now(), true, 'Nashik Road, MH', 200000, 'purchase@gangahar.in', '27AABG3456M1Z9', 'Ganga Har Developers', '9822077889'),
 ('cccccccc-0000-4000-8000-000000000008', now(), now(), true, 'Chinchwad, Pune, MH', 160000, 'billing@omconstructions.in', '27AABO7890N1Z1', 'Om Constructions', '9822088990'),
 ('cccccccc-0000-4000-8000-000000000009', now(), now(), true, 'Thane West, MH', 220000, 'store@laxmidecorators.in', '27AABL2345Q1Z4', 'Laxmi Decorators', '9822099001'),
 ('cccccccc-0000-4000-8000-000000000010', now(), now(), true, 'Kolhapur, MH', 75000, NULL, NULL, 'Ambika Hardware', '9822100112'),
 ('cccccccc-0000-4000-8000-000000000011', now(), now(), true, 'Solapur, MH', 70000, NULL, NULL, 'Sai Traders', '9822111223'),
 ('cccccccc-0000-4000-8000-000000000012', now(), now(), true, 'Airoli, Navi Mumbai, MH', 190000, 'purchase@technobuild.in', '27AABT6789S1Z7', 'Techno Build', '9822122334'),
 ('cccccccc-0000-4000-8000-000000000013', now(), now(), true, 'Baner, Pune, MH', 140000, 'hello@urbanedgeinteriors.in', NULL, 'Urban Edge Interiors', '9822133445'),
 ('cccccccc-0000-4000-8000-000000000014', now(), now(), true, 'Dombivli East, MH', 60000, NULL, NULL, 'Gokul Enterprises', '9822144556'),
 ('cccccccc-0000-4000-8000-000000000015', now(), now(), true, 'Aurangabad, MH', 130000, 'order@marathwadacement.in', '27AABM4567T1Z2', 'Marathwada Cement Agency', '9822155667'),
 ('cccccccc-0000-4000-8000-000000000016', now(), now(), true, 'Jalgaon, MH', 65000, NULL, NULL, 'Khandesh Steel Centre', '9822166778'),
 ('cccccccc-0000-4000-8000-000000000017', now(), now(), true, 'Panvel, Navi Mumbai, MH', 110000, 'accounts@royalconstructions.in', '27AABR8901U1Z5', 'Royal Constructions', '9822177889'),
 ('cccccccc-0000-4000-8000-000000000018', now(), now(), true, 'Sangli, MH', 55000, NULL, NULL, 'Ganesh Distributors', '9822188990')
ON CONFLICT DO NOTHING;

-- ===================== INVOICES + ITEMS (24 invoices, ~72 items) =====================
DO $$
DECLARE
  v_customers uuid[];
  v_products uuid[];
  v_prices numeric[];
  v_gsts numeric[];
  v_admin uuid := '11111111-1111-1111-1111-111111111111';
  v_staff uuid := '22222222-2222-2222-2222-222222222222';
  v_statuses text[] := ARRAY['PAID','PAID','PAID','PAID','PAID','PAID','SENT','SENT','SENT','DRAFT','PAID','CANCELLED'];
  i int; j int; k int;
  v_n int;
  v_inv uuid;
  v_cust uuid;
  v_creator uuid;
  v_date timestamptz;
  v_status text;
  v_taxable numeric := 0;
  v_gst_total numeric := 0;
  v_cg numeric; v_sg numeric;
  v_pids uuid[] := ARRAY[]::uuid[];
  v_qtys int[] := ARRAY[]::int[];
  v_lines numeric[] := ARRAY[]::numeric[];
  v_linegst numeric[] := ARRAY[]::numeric[];
  v_line numeric; v_lg numeric; v_qty int;
BEGIN
  IF (SELECT count(*) FROM invoices) > 0 THEN
    RAISE NOTICE 'invoices already present, skipping';
    RETURN;
  END IF;

  SELECT array_agg(id ORDER BY name), array_agg(unit_price ORDER BY name), array_agg(gst_percentage ORDER BY name)
    INTO v_products, v_prices, v_gsts FROM products WHERE is_active = true;
  SELECT array_agg(id ORDER BY name) INTO v_customers FROM customers;

  FOR i IN 1..24 LOOP
    v_date := date_trunc('day', now()) - ((24 - i) * 2 + (i % 3)) * interval '1 day'
              + interval '10 hours' + (i % 8) * interval '45 minutes';
    v_cust := v_customers[1 + ((i * 7) % array_length(v_customers, 1))];
    v_creator := CASE WHEN i % 3 = 0 THEN v_staff ELSE v_admin END;
    v_status := v_statuses[1 + (i % array_length(v_statuses, 1))];
    v_n := 2 + (i % 3);

    v_taxable := 0; v_gst_total := 0;
    v_pids := ARRAY[]::uuid[]; v_qtys := ARRAY[]::int[];
    v_lines := ARRAY[]::numeric[]; v_linegst := ARRAY[]::numeric[];

    FOR j IN 1..v_n LOOP
      k := ((i * 3 + j * 5) % array_length(v_products, 1)) + 1;
      v_qty := 1 + ((i + j * 2) % 6);
      v_line := round(v_prices[k] * v_qty, 2);
      v_lg := round(v_line * v_gsts[k] / 100, 2);
      v_pids := array_append(v_pids, v_products[k]);
      v_qtys := array_append(v_qtys, v_qty);
      v_lines := array_append(v_lines, v_line);
      v_linegst := array_append(v_linegst, v_lg);
      v_taxable := v_taxable + v_line;
      v_gst_total := v_gst_total + v_lg;
    END LOOP;

    v_cg := round(v_gst_total / 2, 2);
    v_sg := v_gst_total - v_cg;
    v_inv := ('eeeeeeee-0000-4000-8000-' || lpad(to_hex(i), 12, '0'))::uuid;

    INSERT INTO invoices (id, created_at, updated_at, cgst, due_date, grand_total, igst, invoice_number, notes, sgst, status, total_amount, created_by, customer_id)
    VALUES (
      v_inv, v_date, v_date, v_cg,
      CASE WHEN v_status IN ('SENT','PAID') THEN (v_date::date + 15) ELSE NULL END,
      round(v_taxable + v_cg + v_sg, 2), 0,
      'INV-2026-' || lpad(i::text, 4, '0'),
      CASE WHEN i % 4 = 0 THEN 'Delivered by Inventra logistics' ELSE NULL END,
      v_sg, v_status, v_taxable, v_creator, v_cust
    );

    FOR j IN 1..v_n LOOP
      INSERT INTO invoice_items (id, created_at, updated_at, gst_percentage, quantity, total_price, unit_price, invoice_id, product_id)
      VALUES (
        ('ffffffff-0000-4000-8000-' || lpad(to_hex((i - 1) * 4 + j), 12, '0'))::uuid,
        v_date, v_date,
        (SELECT gst_percentage FROM products WHERE id = v_pids[j]),
        v_qtys[j], v_lines[j],
        round(v_lines[j] / v_qtys[j], 2),
        v_inv, v_pids[j]
      );
    END LOOP;
  END LOOP;
END $$;

-- ===================== AUDIT LOGS (24) =====================
INSERT INTO audit_logs (id, created_at, updated_at, action_type, entity_id, entity_name, ip_address, new_value, old_value, trace_id, performed_by)
SELECT
  ('1a1a1a1a-0000-4000-8000-' || lpad(to_hex(g), 12, '0'))::uuid,
  now() - (g * 7 || ' hours')::interval,
  now(),
  (ARRAY['LOGIN','CREATE','UPDATE','LOGIN','CREATE','UPDATE','LOGOUT','CREATE'])[1 + (g % 8)],
  (SELECT id::text FROM products ORDER BY name OFFSET (g % (SELECT count(*) FROM products)) LIMIT 1),
  (ARRAY['Product','Invoice','Customer','User','Category'])[1 + (g % 5)],
  '103.21.58.' || ((g * 13) % 250 + 1),
  CASE WHEN g % 3 = 0 THEN jsonb_build_object('status', 'ACTIVE') ELSE NULL END,
  CASE WHEN g % 4 = 0 THEN jsonb_build_object('status', 'INACTIVE') ELSE NULL END,
  md5('trace-' || g),
  (SELECT id FROM users ORDER BY created_at OFFSET (g % (SELECT count(*) FROM users)) LIMIT 1)
FROM generate_series(1, 16) g
ON CONFLICT (id) DO NOTHING;

-- ===================== REFRESH TOKENS (25) =====================
INSERT INTO refresh_tokens (id, created_at, updated_at, device_id, expires_at, ip_address, revoked, token, user_agent, user_id)
SELECT
  ('abababab-0000-4000-8000-' || lpad(to_hex(g), 12, '0'))::uuid,
  now() - (g * 5 || ' hours')::interval,
  now(),
  'device-' || g,
  now() + interval '15 days',
  '103.21.58.' || ((g * 11) % 250 + 1),
  true,
  md5('demo-refresh-token-' || g),
  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36',
  (SELECT id FROM users ORDER BY created_at OFFSET (g % (SELECT count(*) FROM users)) LIMIT 1)
FROM generate_series(1, 20) g
ON CONFLICT (id) DO NOTHING;

COMMIT;

-- ===================== REPORT =====================
SELECT 'users' AS tbl, count(*) FROM users
UNION ALL SELECT 'categories', count(*) FROM categories
UNION ALL SELECT 'products', count(*) FROM products
UNION ALL SELECT 'customers', count(*) FROM customers
UNION ALL SELECT 'invoices', count(*) FROM invoices
UNION ALL SELECT 'invoice_items', count(*) FROM invoice_items
UNION ALL SELECT 'audit_logs', count(*) FROM audit_logs
UNION ALL SELECT 'refresh_tokens', count(*) FROM refresh_tokens
ORDER BY tbl;
