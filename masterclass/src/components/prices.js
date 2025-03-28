import React from 'react';

function Prices(props) {
    return (
        <div>
            <h1>These prices are from the API</h1>
            {props.prices && props.prices.length > 0 ? (
                props.prices.map((price) => (
                    <div key={price.id}>
                        <h2>Price: {price.price}</h2>
                        <p>Created At: {price.created_at}</p>
                        <p>Updated At: {price.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No prices available</p>
            )}
        </div>
    );
}

export default Prices;