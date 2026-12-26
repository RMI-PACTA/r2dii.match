test_that("fake_lbk w/ lenght-2 input outpus 2 rows", {
  expect_equal(nrow(fake_lbk(c("a", "a"))), 2L)
})

test_that("fake_abcd w/ lenght-2 input outpus 2 rows", {
  expect_equal(nrow(fake_abcd(c("a", "a"))), 2L)
})

test_that("fake_matched w/ lenght-2 input outpus 2 rows", {
  expect_equal(nrow(fake_matched(c("a", "a"))), 2L)
})

test_that("fake_lbk creates new columns", {
  expect_named(
    fake_lbk(new1 = 1, new2 = 1),
    c(names(fake_lbk()), "new1", "new2")
  )
})

test_that("fake_lbk includes unique id_loan by default and works with prioritize (#520)", {
  skip_if_r2dii_data_outdated()

  expect_identical(fake_lbk()$id_loan, "L1")
  expect_identical(
    fake_lbk(sector_classification_system = c("NACE", "NACE"))$id_loan,
    c("L1", "L2")
  )
  expect_no_error(prioritize(match_name(fake_lbk(), fake_abcd())))
})
