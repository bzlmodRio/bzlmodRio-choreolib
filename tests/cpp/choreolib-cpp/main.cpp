
#include <wpi/hal/HAL.h>

#include <choreo/Choreo.hpp>
#include <iostream>

int main() {
  HAL_Initialize();
  choreo::Choreo::LoadTrajectory<choreo::SwerveSample>("Test");
  std::cout << "Hello World" << std::endl;
  // std::cout << xxx << std::endl;
  return 0;
}
