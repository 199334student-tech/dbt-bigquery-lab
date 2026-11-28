
select
    t.`_id` as pracownik_id,
    x.umiejetnosc,
    x.poziom
from {{ source('raw_mongo', 'raw_pracownicy') }} as t,
unnest([
    struct('Java' as umiejetnosc, t.Doswiadczenie.Java as poziom),
    struct('C++' as umiejetnosc, t.Doswiadczenie.`C++` as poziom),
    struct('MongoDB' as umiejetnosc, t.Doswiadczenie.MongoDB as poziom),
    struct('C#' as umiejetnosc, t.Doswiadczenie.`C#` as poziom),
    struct('Python' as umiejetnosc, t.Doswiadczenie.Python as poziom),
    struct('Angular' as umiejetnosc, t.Doswiadczenie.Angular as poziom),
    struct('Elixir' as umiejetnosc, t.Doswiadczenie.Elixir as poziom),
    struct('Robot' as umiejetnosc, t.Doswiadczenie.Robot as poziom),
    struct('Selenium' as umiejetnosc, t.Doswiadczenie.Selenium as poziom),
    struct('SapERP' as umiejetnosc, t.Doswiadczenie.SapERP as poziom)
]) as x
where x.poziom is not null
