function [message] = ViciValco_sv_set_ID_v1(s_connect, ID_out, ID_in);
% function for setting or resetting the ID of a ViciValco selector valve via a comport

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
% ID_out - this is the ID that you want to set the device to, valid inputs are 1-9 or A-Z 
% ID_in - (optional) the current ID of the valve if set, this should just be a number EG: 6
%
% Output:
% message - confirmation that valve ID has been reset 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 13/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% if valve currently has no ID
if nargin == 2;
    % flushes valve
    flush(s_connect);
    
    % pauses for flush
    pause(0.5)
    
    % Writes reset to valve to reset ID   
    writeline(s_connect, append('ID', num2str(ID_out)));

    % pauses for write 
    pause(0.5)
    
    % counts the bytes that the valve responds with  
    bytes_avail = s_connect.NumBytesAvailable;

    % pauses to allow a full read of the valve 
    pause(0.5)

    % reads from valve
    resp = read(s_connect, bytes_avail, 'char');

    % output message 
    message = append('Valve ID set to ', resp(:,1));

% If valve already has ID
else

    % flushes valve
    flush(s_connect);
    
    % pauses for flush
    pause(0.5)
    
    % Writes reset to valve to reset ID   
    writeline(s_connect, append(num2str(ID_in), 'ID', num2str(ID_out)));

    % pauses for write 
    pause(0.5)
    
    % counts the bytes that the valve responds with  
    bytes_avail = s_connect.NumBytesAvailable;

    % pauses to allow a full read of the valve
    pause(0.5)

    % reads from valve
    resp = read(s_connect, bytes_avail, 'char');

    % output message 
    message = append('Valve ID set to ', resp(:,1));


end

% displays output message
disp(message)

end




