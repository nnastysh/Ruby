import React from 'react';

function Formats(props) {
    return (
        <div>
            <h1>These formats are from the API</h1>
            {props.formats && props.formats.length > 0 ? (
                props.formats.map((format) => (
                    <div key={format.id}>
                        <h2>Format: {format.format}</h2>
                        <p>Language ID: {format.language_id}</p>
                        <p>Created At: {format.created_at}</p>
                        <p>Updated At: {format.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No formats available</p>
            )}
        </div>
    );
}

export default Formats;