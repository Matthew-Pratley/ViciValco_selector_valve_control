function [message] = ViciValco_sv_baud_v1(s_connect, value, ID);
% function for setting the position of a ViciValco selector valve to home (position 1)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
% value - this should be a baudrate vale either: 4800, 9600, 19200, 38400, 57600, or 115200
%%%%%%%%% Other input can be 'read' to read the current baudrate of the connected valve %%%%%%%%%%%%%%
% ID -(optional) the current ID of the valve if set, this should just be a number or letter EG: 6 or A-Z
%
% Output:
% message - confirmation that valve has been set to the home position 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 15/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% tests for test to read value
text_test = ischar(value);

% assess if ID is given, if so sets ID to string
if nargin == 2;
    % if no ID given assume ID = 0;
    ID = '';
else
    % if ID is given set to string
    ID = num2str(ID);
end

% decided if read or not from text test 
if text_test == 1;
    % flushes valve memory
    flush(s_connect);

    % pauses for flush
    pause(0.5);

    % Writes message to home valve
    writeline(s_connect, append(ID, 'SB'));

    % pauses for write
    pause(0.5);
    
    % counts the bytes that the valve responds with  
    bytes_avail = s_connect.NumBytesAvailable;

    % pauses for read
    pause(0.5);
    
    % response from valve
    resp = read(s_connect, bytes_avail, 'char');

    if size(ID, 2) == 0;
        message = append('Valve Baudrate set to: ', resp(:, 3:end));
    else;
        message = append('Valve with ID', ID, 'Baudrate set to: ', resp(:, 3:end));
    end


% when not reading - sets valve baurate
else
     % flushes valve memory
    flush(s_connect);

    % pauses for flush
    pause(0.5);

    % Writes message to home valve
    writeline(s_connect, append(ID, 'SB', num2str(value)));
    
    % baurate set message
    message = append('Valve Baudrate set to: ', valve, 'Please reconnect valve to continue operation')

end
% displays message
disp(message)
end