import React from 'react';

function Events(props) {
    return (
        <div>
            <h1>These events are from the API</h1>
            {props.events && props.events.length > 0 ? (
                props.events.map((event) => (
                    <div key={event.id}>
                        <h2>Topic: {event.topic}</h2>
                        <p>City ID: {event.city_id}</p>
                        <p>Created At: {event.created_at}</p>
                        <p>Updated At: {event.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No events available</p>
            )}
        </div>
    );
}

export default Events;