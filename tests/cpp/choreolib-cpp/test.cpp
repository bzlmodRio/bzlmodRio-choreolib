
#include <wpi/hal/HAL.h>

#include <choreo/Choreo.hpp>

#include "gtest/gtest.h"

TEST(BasicTest, Basic) {
  HAL_Initialize();
  auto maybeTrajectory =
      choreo::Choreo::LoadTrajectory<choreo::SwerveSample>("Test");
  EXPECT_FALSE(maybeTrajectory);
}
