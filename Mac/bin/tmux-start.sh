#!/bin/bash
tmux new-session -d -s Organization -n zsh -c ~/Documents/_Organization
tmux new-window -t Organization -n llm -c ~/Documents/_Organization
tmux send-keys -t Organization 'optimus' Enter
tmux new-window -t Organization -n radar -c ~/Documents/_Organization
tmux send-keys -t Organization 'ra --board --mine | n -' Enter
tmux new-window -t Organization -n explorer -c ~
tmux send-keys -t Organization 'yazi' Enter
tmux new-window -t Organization -n learn -c ~/Documents/_Organization

tmux new-session -d -s Dashboardd -n webserver -c ~/Dev/Dashboard
tmux send-keys -t Dashboardd 'source ~/Dev/Dashboard/venv/bin/activate && cd website && python3 manage.py runserver 8000' Enter
tmux new-window -t Dashboardd -n zsh -c ~/Dev/Dashboard
tmux send-keys -t Dashboardd 'source ~/Dev/Dashboard/venv/bin/activate && cd website' Enter

tmux new-session -d -s Provision-helperd -n webserver -c ~/Dev/provision-helper
tmux send-keys -t Provision-helperd 'python3 manage.py runserver 8001' Enter

tmux a -t Organization
