-- My Wellbeing Homes Ltd properties (7 Dec 2026, owner request), from the housing benefit payment schedule
-- My_Wellbeing_Homes_Ltd_1.xlsx (Period 12 FY 2026). Only the property addresses are taken: no claimant names,
-- claim numbers or payment amounts. The schedule has no postcodes, so postcode is left blank for the office to add.
-- A property already on the Hub at the same address (in any company) is not duplicated: if it belongs to another
-- company it is linked to Wellbeing Homes instead, so both can see it. Safe to run again.
with src(ref, street, locality, city, extra) as (values
  ('WHM-29-HEADINGLEY', '29 Headingley Road', 'Handsworth', 'Birmingham', 'Council Tax band A, 6 bedrooms (from the council tax line).'),
  ('WHM-71-BANDYWOOD', '71 Bandywood Road', 'Kingstanding', 'Birmingham', 'Council Tax band B, 4 bedrooms (from the council tax line).'),
  ('WHM-7-HUNTLY', '7 Huntly Road', 'Edgbaston', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-62-LANSDOWNE', '62 Lansdowne Road', 'Handsworth', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-61-GOODE', '61 Goode Avenue', 'Winson Green', 'Birmingham', 'Council Tax band B, 4 bedrooms (from the council tax line).'),
  ('WHM-121-SOHOHILL-F1', 'Flat 1, 121 Soho Hill', 'Handsworth', 'Birmingham', 'Council Tax band A, 2 bedrooms (from the council tax line).'),
  ('WHM-121-SOHOHILL-F2', 'Flat 2, 121 Soho Hill', 'Handsworth', 'Birmingham', 'Council Tax band A, 2 bedrooms (from the council tax line).'),
  ('WHM-121-SOHOHILL-RO', 'Flat R/O, 121 Soho Hill', 'Handsworth', 'Birmingham', 'No council tax line for this flat in the schedule.'),
  ('WHM-200-WESTMINSTER', '200 Westminster Road', null, 'Birmingham', 'Council Tax band A, 4 bedrooms (from the council tax line).'),
  ('WHM-211-WESTBLVD', '211 West Boulevard', 'Quinton', 'Birmingham', 'Council Tax band B, 4 bedrooms (from the council tax line).'),
  ('WHM-330A-SOHO', '330a Soho Road', null, 'Birmingham', 'Council Tax band A, 7 bedrooms (from the council tax line).'),
  ('WHM-75-GILLOTT', '75 Gillott Road', null, 'Birmingham', 'Council Tax band C, 6 bedrooms (from the council tax line).'),
  ('WHM-31-GOODE', '31 Goode Avenue', null, 'Birmingham', 'Council Tax band B, 5 bedrooms (from the council tax line).'),
  ('WHM-109-BLAKELAND', '109 Blakeland Road', null, 'Birmingham', 'Council Tax band C, 3 bedrooms (from the council tax line).'),
  ('WHM-339-OXHILL', '339 Oxhill Road', 'Handsworth', 'Birmingham', 'Council Tax band B, 4 bedrooms (from the council tax line).'),
  ('WHM-28-CROCKETTS', '28 Crocketts Road', 'Handsworth', 'Birmingham', 'Council Tax band A, 4 bedrooms (from the council tax line).'),
  ('WHM-82-GLENDOWER', '82 Glendower Road', 'Perry Barr', 'Birmingham', 'Council Tax band B, 5 bedrooms (from the council tax line).'),
  ('WHM-46-BRAGG', '46 Bragg Road', null, 'Birmingham', 'Council Tax band C, 5 bedrooms (from the council tax line).'),
  ('WHM-43-HAMSTEADHALL', '43 Hamstead Hall Road', null, 'Birmingham', 'Council Tax band E, 5 bedrooms (from the council tax line).'),
  ('WHM-30-OXHILL', '30 Oxhill Road', 'Handsworth', 'Birmingham', 'Council Tax band B, 5 bedrooms (from the council tax line).'),
  ('WHM-72-ASHWIN', '72 Ashwin Road', null, 'Birmingham', 'Council Tax band A, 4 bedrooms (from the council tax line).'),
  ('WHM-177-HEATH', '177 Heath Street', null, 'Birmingham', 'Council Tax band B, 3 bedrooms (from the council tax line).'),
  ('WHM-2-SCHOLARS', '2 Scholars Close', 'Handsworth', 'Birmingham', 'Council Tax band E, 6 bedrooms (from the council tax line).'),
  ('WHM-4-PARK', '4 Park Road', 'Moseley', 'Birmingham', 'Council Tax band E, 14 bedrooms (from the council tax line).'),
  ('WHM-45-WOODSTOCK', '45 Woodstock Road', 'Handsworth', 'Birmingham', 'Council Tax band A, 3 bedrooms (from the council tax line).'),
  ('WHM-227-ROTTONPARK', '227 Rotton Park Road', null, 'Birmingham', 'Council Tax band C, 6 bedrooms (from the council tax line).'),
  ('WHM-481-WARWICK', '481 Warwick Road', 'Tyseley', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-175-CITY', '175 City Road', null, 'Birmingham', 'Council Tax band C, 6 bedrooms (from the council tax line).'),
  ('WHM-83-GIBSON', '83 Gibson Road', null, 'Birmingham', 'Council Tax band D, 6 bedrooms (from the council tax line).'),
  ('WHM-30-HAMPTON', '30 Hampton Road', 'Aston', 'Birmingham', 'Council Tax band C, 6 bedrooms (from the council tax line).'),
  ('WHM-135-WOLVERHAMPTONS', '135 Wolverhampton Road South', 'Quinton', 'Birmingham', 'Council Tax band C, 4 bedrooms (from the council tax line).'),
  ('WHM-84-MURDOCK', '84 Murdock Road', 'Handsworth', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-24-STMARKS', '24 St Marks Crescent', 'Ladywood', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-15-KEEPERS', '15 Keepers Close', 'Hockley', 'Birmingham', 'Council Tax band D, 6 bedrooms (from the council tax line).'),
  ('WHM-255-LODGE', '255 Lodge Road', 'Hockley', 'Birmingham', 'Council Tax band A, 6 bedrooms (from the council tax line).'),
  ('WHM-220-GARRETTSGREEN', '220 Garretts Green Lane', null, 'Birmingham', 'Council Tax band C, 6 bedrooms (from the council tax line).'),
  ('WHM-704-PERSHORE', '704 Pershore Road', 'Selly Park', 'Birmingham', 'Council Tax band B, 6 bedrooms (from the council tax line).'),
  ('WHM-9-WHILE', '9 While Road', null, 'Sutton Coldfield', 'Council Tax band E, 6 bedrooms (from the council tax line).')
), wh as (select id from companies where code = 'WHM'),
norm as (select s.*, regexp_replace(lower(s.street), '[^a-z0-9]', '', 'g') k from src s),
found as (
  select n.*, (select p.id from properties p where regexp_replace(lower(p.address_line1), '[^a-z0-9]', '', 'g') = n.k
                  or regexp_replace(lower(p.name), '[^a-z0-9]', '', 'g') = n.k order by (p.company_id = (select id from wh)) desc, p.created_at limit 1) pid
  from norm n
), linked as (
  insert into property_company_links (property_id, company_id, arrangement)
  select f.pid, wh.id, 'On the My Wellbeing Homes Ltd housing benefit schedule (Period 12 FY 2026)'
    from found f, wh, properties p where p.id = f.pid and p.company_id <> wh.id
  on conflict do nothing returning property_id
)
insert into properties (company_id, ref, name, address_line1, address_line2, city, postcode, status, notes)
select wh.id, f.ref, f.street, f.street, f.locality, f.city, '', 'active',
       'Added from the My Wellbeing Homes Ltd housing benefit schedule (Period 12 FY 2026), 7 Dec 2026. ' || f.extra ||
       ' Postcode not in the source: add it on the property.'
  from found f, wh
 where f.pid is null
on conflict (company_id, ref) do nothing;
