function [message] = ViciValco_sv_pos_v1(s_connect, pos, ID);
% function for setting the position of a ViciValco selector valve via a comport

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input:
% s_connect - the current serial object for the valve
% pos - this is the ID that you want to set the device to, valid inputs are 1-9, A-Z, or to read the position input 'read' 
%%%%%%%%%%%%%%%%%% this has the special input of 'read' to read the current-position of a valve %%%%%%%%%%%%%%%%%%%
% ID -(optional) the current ID of the valve if set, this should just be a number or letter EG: 6 or A-Z
%
% Output:
% message - confirmation that valve ID has been reset 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Written by: Matthew Pratley
% Date 14/08/2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% tests input for text
text_test = ischar(pos);

% for reading of position - 'read' input to pos
if text_test == 1;
    % if input has no idea assume no ID on valve else change ID from number to string
    if nargin == 2;
        ID = '';
    else
        ID = num2str(ID);
    end

    % flushes valve memory
    flush(s_connect);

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

        % output checks and messages
        % for valves with no ID input
        if size(ID, 1) == 0;
            % no id given message
            message= append('Valve currently set to position ', resp(:, 3:4));
           
        % if valve ID is given 
        elseif size(ID, 1) == 1;
            % if ID is given and correct message
                message = append('Valve ID: ', ID, ' currently set to position ', resp(:, 4:5));
        end
    end
        
else
    % if input has no idea assume no ID on valve else change ID from number to string
    if nargin == 2;
        ID = '';
    else
        ID = num2str(ID);
    end

    % flushes valve memory
    flush(s_connect);

    % pauses for flush
    pause(0.5);

    % Writes position and ID to valve
    writeline(s_connect, append(ID, 'GO', num2str(pos)));

    % pauses for write
    pause(0.5);

    % flushes valve memory
    flush(s_connect);

    % pauses for flush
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
            if str2num(resp(:, 3:4)) == pos;
                message= append('Valve set to position ', resp(:, 3:4));
            % if position read does not equal input position
            else
                message = append('Valve not set, current position ', resp(:, 3:4), ' please check input data or valve ID');
            end

        % if valve ID is given 
        elseif size(ID, 1) == 1;
            % if position read = input position
            if str2num(resp(:, 4:5)) == pos;
                message = append('Valve ID: ', ID, ' set to position ', resp(:, 4:5));
            % if position read does not equal input position
            else
                message = append('Valve ID: ', ID, ' not set, current position ', resp(:, 4:5), ' please check input data or valve ID');
            end
        end
    end
end
% displays output message
disp(message);

end
