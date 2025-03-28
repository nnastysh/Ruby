import React from 'react';

function Groups(props) {
    return (
        <div>
            <h1>These groups are from the API</h1>
            {props.groups && props.groups.length > 0 ? (
                props.groups.map((group) => (
                    <div key={group.id}>
                        <h2>Group Name: {group.group_name}</h2>
                        <p>Created At: {group.created_at}</p>
                        <p>Updated At: {group.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No groups available</p>
            )}
        </div>
    );
}

export default Groups;