import React from 'react';

function Clients(props) {
    return (
        <div>
            <h1>These clients are from the API</h1>
            {props.clients && props.clients.length > 0 ? (
                props.clients.map((client) => (
                    <div key={client.id}>
                        <h2>{client.first_name} {client.last_name}</h2>
                        <p>Email: {client.email}</p>
                        <p>Phone ID: {client.client_phone_id}</p>
                        <p>Group ID: {client.group_id}</p>
                        <p>Created At: {client.created_at}</p>
                        <p>Updated At: {client.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No clients available</p>
            )}
        </div>
    );
}

export default Clients;