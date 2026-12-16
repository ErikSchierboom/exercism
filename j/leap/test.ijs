load 'leap.ijs'


leap_year_test_01_ignore=: 0
test_leap_year_test_01  =: monad define
  Description=: 'year not divisible by 4 in common year'

  year    =. 2015
  expected=. 0
  assert expected -: leap_year 2015
)

leap_year_test_02_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_02  =: monad define
  Description=: 'year divisible by 2, not divisible by 4 in common year'

  year    =. 1970
  expected=. 0
  assert expected -: leap_year 1970
)

leap_year_test_03_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_03  =: monad define
  Description=: 'year divisible by 4, not divisible by 100 in leap year'

  year    =. 1996
  expected=. 1
  assert expected -: leap_year 1996
)

leap_year_test_04_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_04  =: monad define
  Description=: 'year divisible by 4 and 5 is still a leap year'

  year    =. 1960
  expected=. 1
  assert expected -: leap_year 1960
)

leap_year_test_05_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_05  =: monad define
  Description=: 'year divisible by 100, not divisible by 400 in common year'

  year    =. 2100
  expected=. 0
  assert expected -: leap_year 2100
)

leap_year_test_06_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_06  =: monad define
  Description=: 'year divisible by 100 but not by 3 is still not a leap year'

  year    =. 1900
  expected=. 0
  assert expected -: leap_year 1900
)

leap_year_test_07_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_07  =: monad define
  Description=: 'year divisible by 400 is leap year'

  year    =. 2000
  expected=. 1
  assert expected -: leap_year 2000
)

leap_year_test_08_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_08  =: monad define
  Description=: 'year divisible by 400 but not by 125 is still a leap year'

  year    =. 2400
  expected=. 1
  assert expected -: leap_year 2400
)

leap_year_test_09_ignore=: 1 NB. Change this value to 0 to run this test
test_leap_year_test_09  =: monad define
  Description=: 'year divisible by 200, not divisible by 400 in common year'

  year    =. 1800
  expected=. 0
  assert expected -: leap_year 1800
)
