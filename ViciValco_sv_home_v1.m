function [message] = ViciValco_sv_home_v1(s_connect, ID);
% function for setting the position of a ViciValco selector valve to home (position 1)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
% ID -(optional) the current ID of the valve if set, this should just be a number or letter EG: 6 or A-Z
%
% Output:
% message - confirmation that valve has been set to the home position 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 15/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% if input has no idea assume no ID on valve else change ID from number to string
if nargin == 1;
    ID = '';
else
    ID = num2str(ID);
end

% flushes valve memory
flush(s_connect);

% pauses for flush
pause(0.5);

% Writes message to home valve
writeline(s_connect, append(ID, 'HM'));

% pauses for write
pause(0.5);

% Writes to read valve position
writeline(s_connect, append(ID, 'CP'));

% pauses for write
pause(0.5);

% counts the bytes that the valve responds with  
bytes_avail = s_connect.NumBytesAvailable;

% pauses for read
pause(0.5);

% catches incorrect inputs from the user
if bytes_avail == 15;
    message = append('Valve connection or invalid input ID or position, please check connection and input data');
else
    % reads from valve
    resp = read(s_connect, bytes_avail, 'char');

    % pauses for read
    pause(0.5);

    % output checks and messages
        % for valves with no ID input
        if size(ID, 1) == 0;
            % if position read = input position
            if str2num(resp(:, 3:4)) == 1;
                message = append('Valve reset to position 1');
            else;
                message = append('Valve reset failed, please check connection or input');
            end
        else 
            if str2num(resp(:, 4:5)) == 1;
                message = append('Valve with ', ID, ' reset to position 1');
            else;
                message = append('Valve with ', ID, 'reset failed, please check connection or input');
            end
        end
end

% displays message
disp(message)
end

