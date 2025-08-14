function [message] = ViciValco_sv_reset_ID_v1(s_connect);
% function for setting or resetting the ID of a ViciValco selector valve via a comport

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
%
% Output:
% message - confirmation the valves ID
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 13/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% flushes valve
flush(s_connect);
    
% pauses for flush

pause(0.5)
    
% Writes reset to valve to reset ID   
writeline(s_connect, '*ID*');

% pauses for write 
pause(0.5)
    
% counts the bytes that the valve responds with  
bytes_avail = s_connect.NumBytesAvailable;

% pauses to allow a full read of the valve 
pause(0.5)

if bytes_avail == 16;
    message = append('Valve ID already set to 0, no need to reset');
elseif bytes_avail == 4;
    message = append('Valve ID successfully reset to 0');
end

% displays message
disp(message);


end




