import React from 'react';

function ClientsPhone(props) {
    return (
        <div>
            <h1>These client phones are from the API</h1>
            {props.clientsPhone && props.clientsPhone.length > 0 ? (
                props.clientsPhone.map((phone) => (
                    <div key={phone.id}>
                        <h2>Phone: {phone.phone}</h2>
                        <p>Created At: {phone.created_at}</p>
                        <p>Updated At: {phone.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No client phones available</p>
            )}
        </div>
    );
}

export default ClientsPhone;