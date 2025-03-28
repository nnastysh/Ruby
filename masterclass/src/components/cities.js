import React from 'react';

function Cities(props) {
    return (
        <div>
            <h1>These cities are from the API</h1>
            {props.cities && props.cities.length > 0 ? (
                props.cities.map((city) => (
                    <div key={city.id}>
                        <h2>{city.city}</h2>
                        <p>Created At: {city.created_at}</p>
                        <p>Updated At: {city.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No cities available</p>
            )}
        </div>
    );
}

export default Cities;