%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% This script gives example inputs of every function used to control the
% ViciValco selector valves. 
% These functions have been tested as of 13/08/2025 and all function.
% 
% For any issues with control please checdk the read me sheet within the folder. 
% For further questions on how to use the functions please feel free to contact
%
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date: 15/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% for a valve with a baurate and no specified COMport (COM1)

[Selector_valve, message] = ViciValco_sv_connection_v1();

%% for a valve with a baurate of 4800 in com 3 and no ID

[Selector_valve, message] = ViciValco_sv_connection_v1('COM3');

%% for a valve with a user input baudrate Eg:9600 in com 3 and no ID

[Selector_valve, message] = ViciValco_sv_connection_v1('COM3', 9600);

%% for a valve with a user input baudrate Eg:9600 in com 3 and an ID of 6

[Selector_valve, message] = ViciValco_sv_connection_v1('COM3', 9600, 6);

%% sets valve ID from no ID to a user defined value between 1-9 or A-Z

[message] = ViciValco_sv_set_ID_v2(Selector_valve, 6);


%% sets valve ID from a known ID to a new user defined value between 1-9 or A-Z
% this changes a valve from an ID of 6 to an ID of 5

[message] = ViciValco_sv_set_ID_v2(Selector_valve, 5, 6);

%% Resets valve ID - does not need an input ID to do this

[message] = ViciValco_sv_reset_ID_v1(Selector_valve);

%% sets valve with no ID to a specific position Eg:10

[message] = ViciValco_sv_pos_v1(Selector_valve, 10);

%% sets valve with an ID of 6 to a specific position Eg:10

[message] = ViciValco_sv_pos_v1(Selector_valve, 10, 6);

%% reads position of valve with no ID

[message] = ViciValco_sv_pos_v1(Selector_valve, 'read');


%% reads position of valve with Id of 6

[message] = ViciValco_sv_pos_v1(Selector_valve, 'read', 6);

%% sets the valve to the home position (position 1)

[message] = ViciValco_sv_home_v1(Selector_valve);

%% sets the valve to the home position (position 1)

[message] = ViciValco_sv_home_v1(Selector_valve, 6);

%% reads baudrate on the connected valve with no ID

[message] = ViciValco_sv_baud_v1(Selector_valve, 'read');

%% reads baudrate on the connected valve with an Id of 6

[message] = ViciValco_sv_baud_v1(Selector_valve, 'read', 6);

%% sets the baudrate to a user input value Eg: 4800 on the connected valve with no ID

[message] = ViciValco_sv_baud_v1(Selector_valve, 4800);

%% sets the baudrate to a user input value Eg: 4800 on the connected valve with an ID of 6

[message] = ViciValco_sv_baud_v1(Selector_valve, 4800, 6);

%% Status check for valve with no ID

[message] = ViciValco_sv_status_v1(Selector_valve);

%% status check for valve with an ID of 6

[message] = ViciValco_sv_status_v1(Selector_valve, 6);













