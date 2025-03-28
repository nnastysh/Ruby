import React from 'react';

function TypeMks(props) {
    return (
        <div>
            <h1>Master Class Types from the API</h1>
            {props.typesMk.map((type) => {
                return (
                    <div key={type.id}>
                        <h2>Type ID: {type.id}</h2>
                        <p>Type Name: {type.type_name}</p>
                    </div>
                );
            })}
        </div>
    );
}

export default TypeMks;
