ALTER SEQUENCE public.cdm_sensitive_content_flag_seq START WITH 9;

INSERT INTO public.cdm_observation_type VALUES (12, 'biodiversity', 'biodiversity');
ALTER SEQUENCE public.cdm_observation_type_seq START WITH 13;


INSERT INTO public.cdm_observed_property VALUES (2, 'wipes', 'wipes');
ALTER SEQUENCE public.cdm_observed_property_seq START WITH 2;

ALTER SEQUENCE public.cdm_unit_seq START WITH 2;
ALTER SEQUENCE public.cdm_case_study_seq START WITH 9;
ALTER SEQUENCE public.cdm_unit_seq START WITH 33;
ALTER SEQUENCE public.cdm_collection_method_seq START WITH 8;
ALTER SEQUENCE public.cdm_contributor_role_seq START WITH 8;
ALTER SEQUENCE public.cdm_location_source_seq START WITH 3;
ALTER SEQUENCE public.cdm_evidence_type_seq START WITH 7;

INSERT INTO public.cdm_validation_status VALUES (8, 'reviewed', 'reviewed');
ALTER SEQUENCE public.cdm_validation_status_seq START WITH 9;

ALTER SEQUENCE public.cdm_validation_method_seq START WITH 7;
ALTER SEQUENCE public.cdm_access_level_seq START WITH 6;
ALTER SEQUENCE public.cdm_retention_class_seq START WITH 2;
ALTER SEQUENCE public.cdm_compliance_relevance_seq START WITH 5;
ALTER SEQUENCE public.cdm_suspected_violation_type_seq START WITH 2;
ALTER SEQUENCE public.cdm_regulatory_domain_seq START WITH 7;
ALTER SEQUENCE public.cdm_evidence_status_seq START WITH 8;
ALTER SEQUENCE public.cdm_evidence_access_restriction_seq START WITH 6;
ALTER SEQUENCE public.cdm_device_or_sensor_seq START WITH 2;
ALTER SEQUENCE public.cdm_device_or_sensor_seq START WITH 7;

DROP VIEW public.cdm_full_properties CASCADE;

CREATE VIEW public.cdm_full_properties
 AS
 SELECT 
    id,
     (SELECT d.name_eng FROM public.cdm_sensitive_content_flag as d 
	  join public.common_data_model as o on d.id = o.sensitive_content_flag_id where o.id = common_data_model.id) AS sensitive_content_flag,
    (SELECT d.name_eng FROM public.cdm_observation_type as d 
	  join public.common_data_model as o on d.id = o.observation_type_id where o.id = common_data_model.id) AS observation_type,
    (SELECT d.name_eng FROM public.cdm_observed_property as d 
	  join public.common_data_model as o on d.id = o.observed_property_id where o.id = common_data_model.id) AS observed_property,
    (SELECT d.name_eng FROM public.cdm_unit as d 
	  join public.common_data_model as o on d.id = o.unit_id where o.id = common_data_model.id) AS unit,
    (SELECT d.name_eng FROM public.cdm_category as d 
	  join public.common_data_model as o on d.id = o.category_id where o.id = common_data_model.id) AS category,
    (SELECT d.name_eng FROM public.cdm_location_source as d 
	  join public.common_data_model as o on d.id = o.location_source_id where o.id = common_data_model.id) AS location_source,
    (SELECT d.name_eng FROM public.cdm_contributor_role as d 
	  join public.common_data_model as o on d.id = o.contributor_role_id where o.id = common_data_model.id) AS contributor_role,
    (SELECT d.name_eng FROM public.cdm_collection_method as d 
	  join public.common_data_model as o on d.id = o.collection_method_id where o.id = common_data_model.id) AS collection_method,
    (SELECT d.name_eng FROM public.cdm_evidence_type as d 
	  join public.common_data_model as o on d.id = o.evidence_type_id where o.id = common_data_model.id) AS evidence_type,
    (SELECT d.name_eng FROM public.cdm_validation_status as d 
	  join public.common_data_model as o on d.id = o.validation_status_id where o.id = common_data_model.id) AS validation_status,
    (SELECT d.name_eng FROM public.cdm_validation_method as d 
	  join public.common_data_model as o on d.id = o.validation_method_id where o.id = common_data_model.id) AS validation_method,
    (SELECT d.name_eng FROM public.cdm_access_level as d 
	  join public.common_data_model as o on d.id = o.access_level_id where o.id = common_data_model.id) AS access_level,
    (SELECT d.name_eng FROM public.cdm_retention_class as d 
	  join public.common_data_model as o on d.id = o.retention_class_id where o.id = common_data_model.id) AS retention_class,
    (SELECT d.name_eng FROM public.cdm_compliance_relevance as d 
	  join public.common_data_model as o on d.id = o.compliance_relevance_id where o.id = common_data_model.id) AS compliance_relevance,
    (SELECT d.name_eng FROM public.cdm_suspected_violation_type as d 
	  join public.common_data_model as o on d.id = o.suspected_violation_type_id where o.id = common_data_model.id) AS suspected_violation_type,
    (SELECT d.name_eng FROM public.cdm_regulatory_domain as d 
	  join public.common_data_model as o on d.id = o.regulatory_domain_id where o.id = common_data_model.id) AS regulatory_domain,
    (SELECT d.name_eng FROM public.cdm_evidence_status as d 
	  join public.common_data_model as o on d.id = o.evidence_status_id where o.id = common_data_model.id) AS evidence_status,
    (SELECT d.name_eng FROM public.cdm_evidence_access_restriction as d 
	  join public.common_data_model as o on d.id = o.evidence_access_restriction_id where o.id = common_data_model.id) AS evidence_access_restriction,
    (SELECT d.name_eng FROM public.cdm_device_or_sensor as d 
	  join public.common_data_model as o on d.id = o.device_or_sensor_id where o.id = common_data_model.id) AS device_or_sensor,
    (SELECT d.name_eng FROM public.cdm_licence as d 
	  join public.common_data_model as o on d.id = o.licence_id where o.id = common_data_model.id) AS licence,
   authority_notified,
   authority_reference,
   campaign_id,
   case_study_id,
   chain_of_custody_reference,
   contributor_id,
   created_at,
   description,
   end_time,
   evidence_id,
   (SELECT ST_GeomFromGeoJSON(geometry) AS geometry),
   location_accuracy_m,
   modified_at,
   observation_id,
   observation_time,
   original_evidence_hash,
   original_record_id,
   personal_data_flag,
   processing_activity_ref,
   protocol_id,
   protocol_version,
   provenance_record::json,
   quality_score,
   record_version,
   submission_time,
   validator_id,
   value
   FROM public.common_data_model;
   
CREATE OR REPLACE FUNCTION ST_CommonDataModelToGeoJson()
RETURNS jsonb AS
$BODY$
    SELECT jsonb_build_object(
        'type',     'FeatureCollection',
        'features', jsonb_agg(feature)
    )
    FROM (
      SELECT jsonb_build_object(
        'type',       'Feature',
        'id',         row.id,
        'geometry',   geometry,
        'properties', to_jsonb(row) - 'id' - 'geometry'
      ) AS feature
      FROM (SELECT * FROM public.cdm_full_properties limit 200) row) features;
$BODY$
LANGUAGE SQL;

create or replace function filter(filter_expression text)
returns table (t1 public.cdm_full_properties) as $$
begin
  return query execute format('select * from public.cdm_full_properties where %s', $1);
end;
$$ language plpgsql;

CREATE OR REPLACE FUNCTION ST_CommonDataModelToGeoJsonFilter(filter_expression text)
RETURNS jsonb AS
$BODY$
    SELECT jsonb_build_object(
        'type',     'FeatureCollection',
        'features', jsonb_agg(feature)
    )
    FROM (
      SELECT jsonb_build_object(
        'type',       'Feature',
        'id',         row.id,
        'geometry',   geometry,
        'properties', to_jsonb(row) - 'id' - 'geometry'
      ) AS feature
      FROM (SELECT * FROM filter($1)) row) features;
$BODY$
LANGUAGE SQL;