function [message] = ViciValco_sv_status_v1(s_connect, ID);
% function for setting the position of a ViciValco selector valve to home (position 1)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
% ID -(optional) the current ID of the valve if set, this should just be a number or letter EG: 6 or A-Z
%
% Output:
% message - The status of the valve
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
writeline(s_connect, append(ID, 'STAT'));

% pauses for write
pause(0.5);

% counts the bytes that the valve responds with  
bytes_avail = s_connect.NumBytesAvailable;

% pauses for read
pause(0.5);

% reads from valve
resp = read(s_connect, bytes_avail, 'char');

% output message 
% for valves with no ID input
if size(ID, 1) == 0;
    % if not ID 
    message= append('Status valve with no ID:', 'Current Position: ', resp(:,3:4), ' Current Mode: ', resp(:, 8), ' Number of Ports: ', resp(:,12:13), ' Valve Offset ', resp(17:18));
else
    % if ID is present
    message= append('Status Valve with ID ', resp(:,1), ': Current Position: ', resp(:,4:5), ' Current Mode: ', resp(:, 10), ' Number of Ports: ', resp(:,15:16), ' Valve Offset ', resp(21:22));
end

% diplays output message 
disp(message);

end