# PROJECT SETUP INSTRUCTION
- Clone this repository
- Open `BCMusic.xcodeproj` and wait until the SPM resolve package finish
- In the target section, select simulator and run to the simulator

# Architechture
<img width="662" height="402" alt="Untitled Diagram drawio" src="https://github.com/user-attachments/assets/0bf971ff-8826-4830-9f64-c10da4d79afb" />

This project use MVVM+Use Case Architecture. 
- UseCase have responsibility to handle data transformation from repostory
- Repository have responsibility to manage source of data

The AudioPlayerManager is made to singleton to make sure, audio still play while user navigating to other screeen.

# UnitTesting And UITesting
## UnitTesting
This project use SwiftTesting as UnitTesting framework. to run UnitTest:
1. In the Target section, change target into BCMusicTests
<img width="343" height="306" alt="Screenshot 2026-12-25 at 01 53 31" src="https://github.com/user-attachments/assets/d858958d-d0cf-436e-9d25-24f67448cd3e" />

2. Select Test in Run Button section by Long Press the Run Button 
<img width="99" height="56" alt="Screenshot 2026-12-25 at 01 55 40" src="https://github.com/user-attachments/assets/d4e437b8-4be2-4f25-ae31-f9cab492ab90" />

3. Xcode will automatically start testing when we select `Test`, and we just wait until xcode give notification if Test finished
This is the report of unittest

<img width="1710" height="1112" alt="Screenshot 2026-12-25 at 00 27 21" src="https://github.com/user-attachments/assets/9903225a-b11d-4b98-88b7-5f9a717967a7" />

## UITest
This project use XCTest as UITesting framework. To run UITest:
1. In the Target section, change target into BCMusicUITests
<img width="343" height="306" alt="Screenshot 2026-12-25 at 01 53 31" src="https://github.com/user-attachments/assets/d858958d-d0cf-436e-9d25-24f67448cd3e" />

2. Select Test in Run Button section by Long Press the Run Button 
<img width="99" height="56" alt="Screenshot 2026-12-25 at 01 55 40" src="https://github.com/user-attachments/assets/d4e437b8-4be2-4f25-ae31-f9cab492ab90" />

3. Xcode will automatically start testing when we select `Test`, and we just wait until xcode give notification if Test finished



