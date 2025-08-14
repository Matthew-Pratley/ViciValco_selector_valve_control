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
% Date: 14/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% connect to valve with no ID
port = 'COM3';

[Selector_valve, message] = ViciValco_sv_connection_v1(port);

%% connect to valve with a valve ID of 6 
port = 'COM3';

[Selector_valve, message] = ViciValco_sv_connection_v1(port, 6);

%% sets valve ID from no ID to a user defined value between 1-9 or A-Z

[message] = ViciValco_sv_set_ID_v2(Selector_valve, 6);


%% sets valve ID from a known ID to a new user defined value between 1-9 or A-Z
% this changes a valve from an ID of 6 to an ID of 5

[message] = ViciValco_sv_set_ID_v2(Selector_valve, 5, 6);

%% Resets valve ID - does not need an input ID to do this

[message] = ViciValco_sv_reset_ID_v1(Selector_valve);

%% sets valve with no ID to a specific position Eg:10

[message] = ViciValco_sv_pos_v1(Selector_valve, 1);

%% sets valve with an ID of 6 to a specific position Eg:10

[message] = ViciValco_sv_pos_v1(Selector_valve, 10, 6);

%% reads position of valve with no ID

[message] = ViciValco_sv_pos_v1(Selector_valve, 'read');


%% reads position of valve with Id of 6

[message] = ViciValco_sv_pos_v1(Selector_valve, 'read', 6);





