-- Allow a college to reuse a facility name in a different building.
-- Existing facility records and college ownership are preserved.
-- Apply once to each existing database after confirming uq_room_college_name exists.

ALTER TABLE rooms
  DROP INDEX uq_room_college_name,
  ADD UNIQUE KEY uq_room_college_building_name (college_id, building, name);
