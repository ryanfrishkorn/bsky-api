create view posts as select cid::VARCHAR as cid, did::VARCHAR as did, feedpost::JSON as feedpost from 'data/recent.parquet';

select 'category', 'count'
union all
select 'total posts', count() as count from posts
union all
select 'embed uri', count() as count from posts where json_extract(feedpost, '$.embed.external.uri') is not null
union all
select 'facets[0]', count() as count from posts where json_extract_string(feedpost, '$.facets[0]') is not null;

-- select 'facets[0].features[0].uri', count() as count from posts where json_extract_string(feedpost, '$.facets[0].features[0].uri') is not null;

-- sample data
-- .mode ascii
select json_pretty(json_extract(feedpost, '$.embed.external.uri')) as uri from posts
    where uri is not null;
