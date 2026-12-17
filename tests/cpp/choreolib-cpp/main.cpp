
#include <choreo/Choreo.hpp>
#include <wpi/hal/HAL.h>

#include <iostream>

int main() {
  HAL_Initialize();
  choreo::Choreo::LoadTrajectory<choreo::SwerveSample>("Test");
  std::cout << "Hello World" << std::endl;
  // std::cout << xxx << std::endl;
  return 0;
}
