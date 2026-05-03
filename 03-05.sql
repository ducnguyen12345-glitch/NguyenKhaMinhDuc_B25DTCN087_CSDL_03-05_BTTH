use edu_pro;

select *
from students
where date_of_birth > (
	select date_of_birth
    from students
    where stu_id = 1
);

select s.full_name, s.stu_id, e.score
from enrollments e
join students s on e.stu_id = s.stu_id
join courses c on e.cou_id = c.cou_id
where c.course_name = 'Tiếng Anh Giao Tiếp'
and e.score = (
    select max(score)
    from enrollments e2
    join courses c2 on e2.cou_id = c2.cou_id
    where c2.course_name = 'Tiếng Anh Giao Tiếp'
);

select *
from students
where stu_id not in (
    select stu_id
    from enrollments
);

delete from enrollments
where cou_id = (
    select cou_id
    from courses
    where course_name = 'Triết học'
);

delete from courses
where course_name = 'Triết học';
