Vici

Written in: MATLAB R2024b
Written by: Matthew Pratley
Date: 15/08/2025
Updated: 15/08/2025


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
General:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
The functions contained control ViciValco Actuated Selector Valves.
Initially, these valves will have factory settings of BaudRate 9600, ID = 0, so the initial connect function uses these settings. 
Once connected, the valve should send a message back to MATLAB which will appear in the command line saying the valve is connected, if this does not happen 
and a message of 'No response from valve please check connection or valve ID', then either the ID or the COMPORT needs checking. The ID, baudrate or other settings
can be checked using the display attached to the valve and this is a fast and easy way to trouble shoot connection problems. 
Each function will output a message either saying the device change has been successful or not and because of this it is suggested that the general use of these functions should follow:
[Message] = function(inputvar);
Where message will be the output message regarding the change to the valve. 
This message will help with troubleshooting and control of the valve. 

As of the last test date below all the functions were working both with and without optional inputs. 
Last test date: 15/08/2025

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Connecting to ViviValco Valve:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Connects to any ViciValvo Valve via an RS232 cable supplied with the valve. Please ensure that the correct cable is used generic cables may not work.

Function: ViciValco_sv_connection_v1.m
Generic use: 
[s_connect, message] = ViciValco_sv_connection_v1(port, baudrate, ID);

Examples:
Use without baud rate and ID:
[s_connect, message] = ViciValco_sv_connection_v1('COM3');

Use without ID:
[s_connect, message] = ViciValco_sv_connection_v1('COM3', 4800);

Use with all inputs:
[s_connect, message] = ViciValco_sv_connection_v1('COM3', 4800, 6);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Reset ID on ViviValco Valve:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Resets the Id on any ViciValvo Valve connected to MATLAB via an RS232 cable supplied with the valve.

Function: ViciValco_sv_reset_ID_v1.m
Generic use: 
[message] = ViciValco_sv_reset_ID_v1(s_connect);

Examples:
[message] = ViciValco_sv_reset_ID_v1(Selector_valve_connection);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Set ID on ViviValco Valve:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Sets the ID on any ViciValvo Valve connected to MATLAB via an RS232 cable supplied with the valve.

Function: ViciValco_sv_set_ID_v2.m
Generic use:
[message] = ViciValco_sv_set_ID_v2(s_connect, ID_out, ID_in);

Examples:
Set a valve with no ID to an ID of 6
[message] = ViciValco_sv_set_ID_v2(Selector_valve_connection, 6);

Set a valve with an ID of 6 to an Id of 5
[message] = ViciValco_sv_set_ID_v2(Selector_valve_connection, 5, 6);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Set or read the position on the ViviValco Valve %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Sets the position on any ViciValvo Valve connected to MATLAB via an RS232 cable supplied with the valve, also has a built in read function so can read position of valve. 

Function: ViciValco_sv_pos_v1.m
Generic use:
[message] = ViciValco_sv_pos_v1(s_connect, pos, ID);

Examples: 
Reading a position of a valve with no ID
[message] = ViciValco_sv_pos_v1(Selector_valve, 'read');

Reading a position of a valve with an ID of 6
[message] = ViciValco_sv_pos_v1(Selector_valve, 'read', 6);

Setting a position of a valve with no ID
[message] = ViciValco_sv_pos_v1(Selector_valve, 'read');

Setting a position of a valve with an ID of 6
[message] = ViciValco_sv_pos_v1(Selector_valve, 'read', 6);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Homes the ViviValco Valve to position 1:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Sends the valve to the home position any ViciValvo Valve connected to MATLAB via an RS232 cable supplied with the valve.

Function: ViciValco_sv_home_v1.m
Generic use:
[message] = ViciValco_sv_home_v1(s_connect, ID);

Example:
Homes valve with no ID
[message] = ViciValco_sv_home_v1(Selector_valve);

Homes valve with an ID of 6

[message] = ViciValco_sv_home_v1(Selector_valve, 6);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Status of ViviValco Valve:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Gets the status of a connected ViciValco Valve connected to MATLAB via an RS232 cable supplied with the valve.

Function: ViciValco_sv_status_v1.m
Generic use:
[message] = ViciValco_sv_home_v1(s_connect, ID);

Examples:
Gets status for selector valve with no ID
[message] = ViciValco_sv_status_v1(Selector_valve);

Gets status for selector valve with an ID of 6
[message] = ViciValco_sv_status_v1(Selector_valve, 6);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Set or read the baudrate on the ViviValco Valve %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Sets or reads the baudrate on any ViciValvo Valve connected to MATLAB via an RS232 cable supplied with the valve, also has a built in read function so can read position of valve. If the baudrate is set then the valve will need to be reconnected before any further commands are sent. The only viable inputs for Baudrate are either:  4800, 9600, 19200, 38400, 57600, or 115200, or 'read' to get a reading of the current BaudRate.

Function: ViciValco_sv_baud_v1.m
Generic use:
[message] = ViciValco_sv_baud_v1(s_connect, value, ID);

Examples:
Read the baudrate on a valve connected with no ID
[message] = ViciValco_sv_baud_v1(Selector_valve, 'read');

Read the baudrate on a valve connected with an ID of 6
[message] = ViciValco_sv_baud_v1(Selector_valve, 'read', 6);

Set the baudrate to 4800 on a valve connected with no ID
[message] = ViciValco_sv_baud_v1(Selector_valve, 4800);

Set the baudrate to 4800 a valve connected with an ID of 6
[message] = ViciValco_sv_baud_v1(Selector_valve, 4800, 6);





























