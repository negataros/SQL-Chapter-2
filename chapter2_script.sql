-- i.  How many counties are represented? How many companies?
select count(company), count(county)
from ecd;


-- ii.  How many companies did not get ANY Economic Development grants (ed) for any of their projects? (Hint, you will probably need a couple of steps to figure this one out)
select company
from ecd
where ed is null;


-- iii.  What is the total capital_investment, in millions, when there was a grant received from the fjtap? Call the column fjtap_cap_invest_mil.
select sum(capital_investment) as fjtap_cap_invest_mil
from ecd
where fjtap is not null;


-- iv.  What is the average number of new jobs for each county_tier?
select avg(county_tier)
from ecd;


-- v.  How many companies are LLCs? Call this value llc_companies. (Hint, combine COUNT() and DISTINCT(). Also, consider that LLC may not always be capitalized the same in company names. Find a SQL keyword that can help you with this.)
select count(distinct(company)) as llc_companies
from ecd
where company like '%LLC' or company like '%llc';

