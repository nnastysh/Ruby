import React from 'react';

function Languages(props) {
    return (
        <div>
            <h1>These languages are from the API</h1>
            {props.languages && props.languages.length > 0 ? (
                props.languages.map((language) => (
                    <div key={language.id}>
                        <h2>{language.language}</h2>
                        <p>Created At: {language.created_at}</p>
                        <p>Updated At: {language.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No languages available</p>
            )}
        </div>
    );
}

export default Languages;